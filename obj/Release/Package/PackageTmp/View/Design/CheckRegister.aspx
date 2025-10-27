<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.CheckRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8">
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

    <script src="../../dist/pdf-lib/pdf-lib.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.worker.min.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <style>
        .fixed-header {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            background-color: #fff; /* Adjust styles as needed */
            z-index: 10; /* Ensure header stays on top */
        }
    </style>
    <script type="text/javascript" charset="utf-8">

        function downloadInspection() {
            var url = "../../content/FileInspection/" + $("#hdDesignInspectionStandardName").val();
            window.open(url);
        }
        function downloadJigRequestSpech() {
            var url = "../../content/FileReqSpecSheet/" + $("#hdDesignRequsetSpecName").val();
            window.open(url);
        }
        function downloadFileEstCost() {
            var url = "../../content/FileEstCost/" + $("#hdDesignEstimateCostName").val() + "";
            window.open(url);
        }

        var CountNo = 0;
        var Rev = "";
        function BinData() {
            $.ajax({
                type: "POST",
                url: "CheckRegister.aspx/AjaxGetDatWaitCheckRegister",
                data: '{CheckBy: "' + sessionStorage.Empno + '"}',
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
                    var result;
                    $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    if (_data.length > 0) {
                        for (var i = 0; i < _data.length; i++) {
                            _data[i].index = i + 1;
                        }

                        var table = $('#example').DataTable({

                            searching: true,
                            data: _data,
                            deferRender: true,
                            destroy: true,
                            columns: [
                                { "data": "index" },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                { "data": "REV" },
                                { "data": "JIGRANK" },
                                { "data": "TYPE_REGISTER" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        var result;

                                        result = "<span>" + row.PREPARED + "(" + row.DATEPREPARED + ")" + "</span>";

                                        // 'sort', 'type' and undefined all just use the integer
                                        return result;
                                    }
                                },
                                {

                                    "data": function (row, type, val, meta) { // can be null or undefined
                                        return "<button type='button' onclick = ' SeeMore(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-primary btn-xs'><i class='fa fa-angle-double-right'></i> SeeMore</button>"
                                    }
                                }
                                //,
                                //{

                                //    "data": function (row, type, val, meta) { // can be null or undefined
                                //        return "<button type='button' onclick = 'CheckRegister(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-success btn-xs'><i class='fa fa-check-square'></i> Check</button>"
                                //    }
                                //}
                                //,

                                //{

                                //    "data": function (row, type, val, meta) {

                                //        return "<button type='button'  onclick = 'RejectRegister(" + '"' + row.JIG_CODE + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-eject'></i> Reject</button>"
                                //    }
                                //}
                            ]
                        });

                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "CheckRegister.aspx/AjaxGetDatWaitCheckRegister",
                            data: '{CheckBy: "' + "" + '"}',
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
                                var result;
                                $("#modalMsgLoading").modal('toggle');
                                _data = response.d;
                                _data = $.parseJSON(_data);
                                for (var i = 0; i < _data.length; i++) {
                                    _data[i].index = i + 1;
                                }

                                var table = $('#example').DataTable({

                                    searching: true,
                                    data: _data,
                                    deferRender: true,
                                    destroy: true,
                                    columns: [
                                        { "data": "index" },
                                        { "data": "JIG_NAME" },
                                        { "data": "JIG_CODE" },
                                        { "data": "REV" },
                                        { "data": "JIGRANK" },
                                        { "data": "TYPE_REGISTER" },

                                        {
                                            "targets": 0,
                                            "data": function (row, type, val, meta) {
                                                var result;

                                                result = "<span>" + row.PREPARED + "(" + row.DATEPREPARED + ")" + "</span>";

                                                // 'sort', 'type' and undefined all just use the integer
                                                return result;
                                            }
                                        },
                                        //{
                                        //    "targets": 0,
                                        //    "data": function (row, type, val, meta) {
                                        //        var result;


                                        //        // 'sort', 'type' and undefined all just use the integer
                                        //        return "";
                                        //    }
                                        //},

                                        {

                                            "data": function (row, type, val, meta) { // can be null or undefined
                                                return "<i class='fa fa-user'></i>Wait->&nbsp;" + row.CHECKBY + ""
                                            }
                                        }
                                        //,

                                        //{

                                        //    "data": function (row, type, val, meta) {

                                        //        return ""
                                        //    }
                                        //}
                                    ]
                                });

                                //$(function () {

                                //    $("#jsGrid").jsGrid({
                                //        width: "100%",
                                //        inserting: false,
                                //        sorting: true,
                                //        paging: true,
                                //        data: _data,
                                //        pageSize: 10,
                                //        pageButtonCount: 5,
                                //        pagerContainer: null,
                                //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                                //        pagePrevText: "ก่อนหน้า",
                                //        pageNextText: "ถัดไป",
                                //        pageFirstText: "หน้าแรก",
                                //        pageLastText: "หน้าสุดท้าย",
                                //        pageNavigatorNextText: "&#8230;",
                                //        pageNavigatorPrevText: "&#8230;",
                                //        fields: [
                                //             {
                                //                 width: 40, align: "center", title: "No", itemTemplate: function (value) {
                                //                     return CountNo++;
                                //                 }
                                //             },
                                //            { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name" },
                                //            { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code" },
                                //           { name: "REV", type: "text", width: "5%", title: "Rev." },
                                //           { name: "JIGRANK", type: "text", width: "5%", title: "Rank" },
                                //            {
                                //                title: "Prepared", type: "text", width: "auto",
                                //                itemTemplate: function (value, item) {
                                //                    var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                //                    var $customButton = $("<span>" + item.PREPARED + "(" + item.DATEPREPARED + ")" + "</span>")
                                //                        .text(item.Name)


                                //                    return $result.add($customButton);
                                //                }
                                //            },
                                //             {
                                //                 title: "", type: "text", width: "auto",
                                //                 itemTemplate: function (value, item) {
                                //                     var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                //                     var $customButton = $("<i class='fa fa-user'></i>Wait->&nbsp;" + item.CHECKBY + "</td>")
                                //                         .text(item.Name)


                                //                     return $result.add($customButton);
                                //                 }
                                //             },

                                //        ]
                                //    });
                                //});

                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });
                    }



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function ModalComment(JigCode) {
            $("#txtJigcode").empty();
            $("#txtJigcode").append(JigCode);
            $("#modalReject").modal();
        }

        function SeeMore(JigCode) {
            var DataJig;
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + JigCode + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#hdDrawingName").val(_data[0]["DRAWING"]);
                    $("#hdDesignReviewName").val(_data[0]["DESIGN_REVIEW"]);
                    $("#hdDesignEstimateCostName").val(_data[0]["CPQ"]);
                    $("#hdDesignInspectionStandardName").val(_data[0]["INS_FILE"]);
                    $("#hdDesignRequsetSpecName").val(_data[0]["REQUEST_SPEC"]);
                    $("#hdRevision").val(_data[0]["REV"]);
                    $("#hdRank").val(_data[0]["JIGRANK"]);
                    $("#hdType").val(_data[0]["TYPE_REGISTER"]);
                    $("#hdWCCode").val(_data[0]["WCCODE"]);
                    $("#hdTypeAttach").val(_data[0]["TYPE_ATTACH"]);
                    $("#hdDesignSpecSheetName").val(_data[0]["SPECSHEET_FILE"]);
                    

                    //$("#lbStatusPDE063").text("[ NG ]");
                    //$("#lbStatusPDE063").css("color", "#8b0707");
                    //$("#lbStatusPDE065").text("[ NG ]");
                    //$("#lbStatusPDE065").css("color", "#8b0707");
                    //$("#lbStatusPDE063ECN").text("[ NG ]");
                    //$("#lbStatusPDE063ECN").css("color", "#8b0707");
                    //$("#lbStatusPDE065ECN").text("[ NG ]");
                    //$("#lbStatusPDE065ECN").css("color", "#8b0707");


                    
                    $("#FileEstCodt").val(_data[0]["CPQ"]);

                    if (_data[0]["TYPE_REGISTER"] == "ECN") {
                        setValidationECNDesign();
                        setModelECN();
                        $("#ddlModelECN").val(_data[0]["MODEL"]);
                        $("#txtJigCodeECN").val(_data[0]["JIG_CODE"]);
                        $("#txtJigNameECN").val(_data[0]["JIG_NAME"]);
                        $("#txtRankECN").val(_data[0]["JIGRANK"]);
                        $("#txtRevECN").val(_data[0]["REV"]);
                        setDesignerECN(_data[0]["CODE_DESIGNER"]);
                        setModifierECN();
                        setWCECN();
                        setDepECN($("#ddlWCECN").val());
                        setSendingCheckECN();
                        $("#ddlECNCatgory").val(_data[0]["ECN_CATGORY"]);
                        $("#txtEcnDesignTime").val(_data[0]["ECN_DESIGN_TIME"]);
                        $("#txt3DECN").val(_data[0]["COST3D"]);
                        $("#txt2DECN").val(_data[0]["COST2D"]);
                        $("#txtEcnDesignCost").val(_data[0]["ECN_DESIGN_COST"]);
                        $("#txtReasonECN").val(_data[0]["REASON_ECN"]);
                        $("#ddlModifyByECN").val(_data[0]["MODIFIER"]);
                        $("#ddlTypeOfAttachECN").val(_data[0]["TYPE_ATTACH"]);
                        $("#txtCommentECN").val(_data[0]["REMARKCENTER"]);
                        $("#modalResECN").modal();
                        $("#detail_jig_ECN").css("display", "block");
                        // $("#jsGrid").css("display", "none");
                    }
                    else if (_data[0]["TYPE_REGISTER"] == "NewDesign") {
                        setValidationNewDesign();
                        setModel();
                        setRevision();
                        setDesigner(_data[0]["CODE_DESIGNER"]);
                        setWC();
                        setDep($("#ddlWC").val());
                        setSendingCheck();

                        $("#ddlModel").val(_data[0]["MODEL"]);
                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtRev").val(_data[0]["REV"]);
                        $("#ddlRank").val(_data[0]["JIGRANK"]);
                        $("#ddlJigType").val(_data[0]["JIGTYPE"]);
                        $("#ddlMain").val(_data[0]["JIG_COMBO"]);
                        $("#ddlTypeOfProduct").val(_data[0]["TYPE_PRODUCT"]);
                        $("#ddlTypeOfAttach").val(_data[0]["TYPE_ATTACH"]);
                        $("#txtDesignTime").val(_data[0]["DESIGN_TIME"]);
                        $("#txt3D").val(_data[0]["COST3D"]);
                        $("#txt2D").val(_data[0]["COST2D"]);
                        $("#txtESTCost").val(_data[0]["DESIGN_COST"]);
                        $("#ddlPhaseRequest").val(_data[0]["PHASE_REQUEST"]);
                        $("#txtReason").val(_data[0]["REASON_REQUEST"]);
                        $("#txtComment").val(_data[0]["REMARKCENTER"]);

 
                        $("#detail_jig").css("display", "block");
                        //$("#jsGrid").css("display", "none");

                        $("#modalRes").modal();
                    }
                    else {

                    }



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function CheckRegister(JigCode) {


            var J4CheckBy = "";
            if ($("#hdType").val() == "NewDesign") {
                J4CheckBy = $("#ddlSendingJ4Check").val();
            }
            else {
                J4CheckBy = $("#ddlSendingJ4CheckECN").val();
            }

            var tempData = {};
            $.extend(tempData, {
                JIG_CODE: JigCode,
                DrawingFile: base64Drawing,
                DesignReviewFile: base64DesignReview,
                SpecSheetFile: base64SpectSheet,
                REV: $("#hdRevision").val(),
                JIGRANK: $("#hdRank").val(),
                WCCODE: $("#hdWCCode").val(),
                J4CHECK_BY: J4CheckBy,
                TYPE_ATTACH: $("#hdTypeAttach").val(),
                TYPE_ATTACH: $("#hdTypeAttach").val(),
                DT_J3CHECK: $("#txtJ3").val(),
            });


            $.ajax({
                type: "POST",
                url: "CheckRegister.aspx/AjaxCheckRegister",
                data: "{RegisterJig: " + JSON.stringify(tempData) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    if ($("#hdType").val() == "NewDesign") {
                        $('#modalRes').loading({
                            theme: 'dark',
                            message: 'Please wait ...',
                            start: true
                        });
                    }
                    else {
                        $('#modalResECN').loading({
                            theme: 'dark',
                            message: 'Please wait ...',
                            start: true
                        });
                    }
                  
                },
                success: function (response) {

                    var _data = response.d;
                    // _data = $.parseJSON(_data);

                    if (_data == "true") {
                        $("#modalOrder").modal("toggle");
                        swal.fire({
                            title: "System notification message",
                            text: "Register checked successfully",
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
                                window.location = "../../View/Design/CheckRegister.aspx";
                            }
                        }); 

                    }
                    else {
                        toastr.error(_data + " or contact admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                    $(':loading').loading('stop');
                }
            });
        }
        function RejectRegister(JigCode) {
            $("#txtJigcode").val(JigCode);
            $("#modalReject").modal();
        }
        function setModel() {
            $("#ddlModel").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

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
                url: "PrepareJig.aspx/AjaxGetWC",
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
                    $("#ddlWC").val(sessionStorage.WC);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDep(WC) {

            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDepartment",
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
        function setRevision() {
            $("#ddlRev").empty();
            $("#ddlRev").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            for (var i = 0; i < 100; i++) {
                $("#ddlRev").append('<option value=' + numeral(i).format('00') + '>' + numeral(i).format('00') + '</option>');
            }

        }
        function setDesigner(EmpNo) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesigner").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesigner").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + " " + value.FIRST_NAME + " " + value.LAST_NAME + '</option>');
                    });
                    $("#ddlDesigner").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheck() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingJ4Check").empty();
            $.ajax({
                type: "POST",
                url: "CheckRegister.aspx/AjaxGetJ4CheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingJ4Check").append('<option value=' + "0" + '>' + "-- Please Select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingJ4Check").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModelECN() {
            $("#ddlModelECN").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModelECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModelECN").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDesignerECN(EmpNo) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesignerECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesignerECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesignerECN").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });

                    $("#ddlDesignerECN").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModifierECN() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlModifyByECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModifyByECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlModifyByECN").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setWCECN() {
            $("#ddlDepECN").empty();
            $("#ddlWCECN").empty();



            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWCECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlWCECN").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

                    });
                    $("#ddlWCECN").val(sessionStorage.WC);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDepECN(WC) {

            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDepartment",
                data: '{Department: "' + WC + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $.each(_data, function (_data, value) {
                        $("#ddlDepECN").append('<option value=' + value.DEPT_CODE + '>' + value.DEPT_ABB_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheckECN() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingJ4CheckECN").empty();
            $.ajax({
                type: "POST",
                url: "CheckRegister.aspx/AjaxGetJ4CheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingJ4CheckECN").append('<option value=' + "0" + '>' + "-- Please Select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingJ4CheckECN").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }


        function validation() {
            if ($("#hdType").val() != "ECN") {



                if ($("#lbStatusPDE063").text() != "[ OK ]") {
                    toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                if ($("#lbStatusPDE065").text() != "[ OK ]") {
                    toastr.error("Please select design review file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            else {
                if ($("#lbStatusPDE063ECN").text() != "[ OK ]") {
                    toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                if ($("#lbStatusPDE065ECN").text() != "[ OK ]") {
                    toastr.error("Please select design review file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            return true;
        }
        function setValidationNewDesign() {
            if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                $("#lbFileName").text("COVER SHEET FOR  DRAWING DESIGN PDE-063");
                $("#lbEstimateCostName").text("JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055");
                $("#lbStatusPDE065").text("[ NG ]");
                $("#lbStatusPDE065").css("color", "#8b0707");
                $("#lbStatusPDE055").text("[ NG ]");
                $("#lbStatusPDE055").css("color", "#8b0707");
                $("#lbStatusPDE054").text("[ NG ]");
                $("#lbStatusPDE054").css("color", "#8b0707");
                $("#lbStatusPDE036").text("[ NG ]");
                $("#lbStatusPDE036").css("color", "#8b0707");
                $("#lbStatusPDE063").text("[ NG ]");
                $("#lbStatusPDE063").css("color", "#8b0707");


                if ($("#hdTypeAttach").val() == "3") {

                    $("#DivSendToCheck").css("display", "none");
                    $("#pde-063").css("display", "none");
                    $("#pde-037").css("display", "block");
                    $("#pde-065").css("display", "none");
                    $("#pde-036").css("display", "none");
                    $("#pde-054").css("display", "block");

                }
                else if ($("#hdTypeAttach").val() == "2") {
                    $("#lbFileName").text("PO APPLICATION REQUEST / DRAWING FROM JAPAN");
                    $("#DivSendToCheck").css("display", "none");
                    $("#pde-063").css("display", "block");
                    $("#pde-037").css("display", "none");
                    $("#pde-065").css("display", "block");
                    $("#pde-036").css("display", "none");
                    $("#pde-065").css("display", "none");
                    
                    if ($("#hdDesignInspectionStandardName").val() != "") {
                        $("#pde-054").css("display", "block");
                    }
                    else {
                        $("#pde-054").css("display", "none");
                    }


                }
                else {
                    $("#DivSendToCheck").css("display", "block");
                    $("#pde-063").css("display", "block");
                    $("#pde-037").css("display", "none");
                    $("#pde-065").css("display", "block");
                    $("#pde-036").css("display", "block");
                    $("#pde-054").css("display", "block");
                }
            }
            else {
                $("#lbFileName").text(" JIG / MACHINE REGISTER & RANK JUDGEMENT SHEET PDE-041");
                $("#lbEstimateCostName").text("การประเมินราคา USER JIG PDE-059");
                $("#lbStatusPDE065").text("[ OK ]");
                $("#lbStatusPDE065").css("color", "#8b0707");
                $("#lbStatusPDE055").text("[ NG ]");
                $("#lbStatusPDE055").css("color", "#8b0707");
                $("#lbStatusPDE054").text("[ OK ]");
                $("#lbStatusPDE054").css("color", "#07dc18");
                $("#lbStatusPDE036").text("[ OK ]");
                $("#lbStatusPDE036").css("color", "#07dc18");
                $("#lbStatusPDE063").text("[ NG ]");
                $("#lbStatusPDE063").css("color", "#8b0707");
                $("#pde-065").css("display", "none");
                $("#pde-055").css("display", "block");
                $("#pde-054").css("display", "none");
                $("#pde-036").css("display", "none");
                $("#pde-037").css("display", "none");
               
            }
        }
        function setValidationECNDesign() {
            if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                $("#lbFileNameECN").text("COVER SHEET FOR  DRAWING DESIGN PDE-063");

                $("#lbStatusPDE065ECN").text("[ NG ]");
                $("#lbStatusPDE065ECN").css("color", "#8b0707");
                $("#lbStatusPDE055ECN").text("[ NG ]");
                $("#lbStatusPDE055ECN").css("color", "#8b0707");
                $("#lbStatusPDE054ECN").text("[ NG ]");
                $("#lbStatusPDE054ECN").css("color", "#8b0707");
                $("#lbStatusPDE036ECN").text("[ NG ]");
                $("#lbStatusPDE036ECN").css("color", "#8b0707");
                $("#lbStatusPDE063ECN").text("[ NG ]");
                $("#lbStatusPDE063ECN").css("color", "#8b0707");


                if ($("#hdTypeAttach").val() == "3") {

                    $("#DivSendToCheckECN").css("display", "none");
                    $("#pde-063ECN").css("display", "none");
                    $("#pde-037ECN").css("display", "block");
                    $("#pde-065ECN").css("display", "none");
                    $("#pde-036ECN").css("display", "none");
                    $("#pde-054ECN").css("display", "block");

                }
                else if ($("#hdTypeAttach").val() == "2") {
                    $("#DivSendToCheckECN").css("display", "none");
                    $("#pde-063ECN").css("display", "block");
                    $("#pde-037ECN").css("display", "none");
                    $("#pde-065ECN").css("display", "block");
                    $("#pde-036ECN").css("display", "none");
                    $("#pde-065ECN").css("display", "none");
                    //$("#pde-054ECN").css("display", "block");

                    if ($("#hdDesignInspectionStandardName").val() != "") {
                        $("#pde-054ECN").css("display", "block");
                    }
                    else {
                        $("#pde-054ECN").css("display", "none");
                    }

                }
                else {
                    $("#DivSendToCheckECN").css("display", "block");
                    $("#pde-063ECN").css("display", "block");
                    $("#pde-037ECN").css("display", "none");
                    $("#pde-065ECN").css("display", "block");
                    $("#pde-036ECN").css("display", "block");
                    $("#pde-054ECN").css("display", "block");

                }
            }
            else {
                $("#lbFileName").text(" JIG / MACHINE REGISTER & RANK JUDGEMENT SHEET PDE-041");
                $("#lbEstimateCostName").text("การประเมินราคา USER JIG PDE-059");
                $("#lbStatusPDE065ECN").text("[ OK ]");
                $("#lbStatusPDE065ECN").css("color", "#07dc18");
                $("#lbStatusPDE055ECN").text("[ OK ]");
                $("#lbStatusPDE055ECN").css("color", "#07dc18");
                $("#lbStatusPDE054ECN").text("[ OK ]");
                $("#lbStatusPDE054ECN").css("color", "#07dc18");
                $("#lbStatusPDE036ECN").text("[ OK ]");
                $("#lbStatusPDE036ECN").css("color", "#07dc18");
                $("#lbStatusPDE063ECN").text("[ NG ]");
                $("#lbStatusPDE063ECN").css("color", "#8b0707");
                $("#pde-065ECN").css("display", "none");
                $("#pde-055ECN").css("display", "block");
                $("#pde-054ECN").css("display", "none");
                $("#pde-036ECN").css("display", "none");


            }
        }
        function setValidationECN() {
            if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                $("#lbFileNameECN").text("COVER SHEET FOR  DRAWING DESIGN PDE-063");
                $("#lbStatusPDE065ECN").text("[ NG ]");
                $("#lbStatusPDE065ECN").css("color", "#8b0707");
                $("#lbStatusPDE055ECN").text("[ NG ]");
                $("#lbStatusPDE055ECN").css("color", "#8b0707");
                $("#lbStatusPDE054ECN").text("[ NG ]");
                $("#lbStatusPDE054ECN").css("color", "#8b0707");
                $("#lbStatusPDE036ECN").text("[ NG ]");
                $("#lbStatusPDE036ECN").css("color", "#8b0707");
                $("#lbStatusPDE063ECN").text("[ NG ]");
                $("#lbStatusPDE063ECN").css("color", "#8b0707");

                $("#pde-065ECN").css("display", "block");
                $("#pde-055ECN").css("display", "block");
                $("#pde-054ECN").css("display", "block");
                $("#pde-036ECN").css("display", "block");
            }
            else {
                $("#lbFileNameECN").text(" JIG / MACHINE REGISTER & RANK JUDGEMENT SHEET PDE-041");
                $("#lbStatusPDE065ECN").text("[ OK ]");
                $("#lbStatusPDE065ECN").css("color", "#07dc18");
                $("#lbStatusPDE055ECN").text("[ NG ]");
                $("#lbStatusPDE055ECN").css("color", "#8b0707");
                $("#lbStatusPDE054ECN").text("[ OK ]");
                $("#lbStatusPDE054ECN").css("color", "#07dc18");
                $("#lbStatusPDE036ECN").text("[ OK ]");
                $("#lbStatusPDE036ECN").css("color", "#07dc18");
                $("#lbStatusPDE063ECN").text("[ NG ]");
                $("#lbStatusPDE063ECN").css("color", "#8b0707");
                $("#pde-065ECN").css("display", "none");
                $("#pde-055ECN").css("display", "block");
                $("#pde-054ECN").css("display", "none");
                $("#pde-036ECN").css("display", "none");

            }
        }
      

        $(document).ready(function () {
            BinData();
            $('body').on('click', '#btnComment', function () {


                var tempData = {};
                $.extend(tempData, {
                    JIG_CODE: $("#txtJigcode").val(),
                    DrawingFile: base64Drawing,
                    DesignReviewFile: base64DesignReview,
                    SpecSheetFile: base64SpectSheet,
                    REV: $("#hdRevision").val(),
                    JIGRANK: $("#hdRank").val(),
                    WCCODE: $("#hdWCCode").val(),
                   // J4CHECK_BY: J4CheckBy,
                    TYPE_ATTACH: $("#hdTypeAttach").val(),
                    REMARKCENTER: $("#txtComment").val(),
                    STATUS: "Rejected"
                });


                if (confirm("Are you sure?") == false) {
                    return false;
                }
                $.ajax({
                    type: "POST",
                    url: "CheckRegister.aspx/AjaxRejectRegister",
                    data: "{RegisterJig: " + JSON.stringify(tempData) + "}",
                    //data: '{JigCode: "' + $("#txtJigcode").val() + '",Status: "' + "Rejected" + '",Remark: "' + $("#txtComment").val() + '"}',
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
                        var _data = response.d;
                        // _data = $.parseJSON(_data);

                        if (_data == 'true') {
                            $("#modalReject").modal("toggle");
                            swal.fire({
                                title: "System notification message",
                                text: "Register returned successfully",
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
                                    BinData();
                                }
                            }); 

                        }
                        else {
                            toastr.error(_data + "  ไม่สามารถ reject กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                    }
                });
            });
            $('body').on('click', '#btnApproveNewDesign', function () {


                if ($("#txtJ3").val() == "") {
                    $("#txtJ3").focus();
                    toastr.error("Please input time check the drawing !", "ข้อความแจ้งเตือนจากระบบ", {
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


                if ($("#hdTypeAttach").val() == "3") {

                    if ($("#lbStatusPDE037").text() != "[ OK ]") {
                        toastr.error("Please select Jig & Tool Design Spec Sheet file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                else if ($("#hdTypeAttach").val() == "2") {
                    if ($("#lbStatusPDE063").text() != "[ OK ]") {
                        toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                else {
                    if ($("#lbStatusPDE063").text() != "[ OK ]") {
                        toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                  
                    if ($("#lbStatusPDE065").text() != "[ OK ]") {
                        toastr.error("Please select design review file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                    if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                        if ($("#ddlSendingJ4Check").val() == "0") {
                            $("#ddlSendingJ4Check").focus();
                            toastr.error("Please select J4 check !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                }

              

               
               
                if (confirm("Are you sure ?") == false) {
                    return false;
                }
                CheckRegister($("#txtJigCode").val());
                // return false;
            });
            $('body').on('click', '#btnReturnNewDesign', function () {

                if (confirm("Are you sure ?") == false) {
                    return false;
                }

                $("#modalRes").modal('toggle');
                RejectRegister($("#txtJigCode").val());
                return false;
            });
            $('body').on('click', '#btnApproveECN', function () {           
                if ($("#hdTypeAttach").val() == "3") {

                    if ($("#lbStatusPDE037ECN").text() != "[ OK ]") {
                        toastr.error("Please select Jig & Tool Design Spec Sheet file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                else if ($("#hdTypeAttach").val() == "2") {
                    if ($("#lbStatusPDE063ECN").text() != "[ OK ]") {
                        toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                else {
                    if ($("#lbStatusPDE063ECN").text() != "[ OK ]") {
                        toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    if ($("#lbStatusPDE065ECN").text() != "[ OK ]") {
                        toastr.error("Please select design review file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                    if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                        if ($("#ddlSendingJ4CheckECN").val() == "0") {
                            $("#ddlSendingJ4CheckECN").focus();
                            toastr.error("Please select J4 check !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                }

                
                if (confirm("Are you sure?") == false) {
                    return false;
                }
                CheckRegister($("#txtJigCodeECN").val());
                // return false;
            });
            $('body').on('click', '#btnReturnECN', function () {

                if (confirm("Are you sure?") == false) {
                    return false;
                }

                $("#modalResECN").modal('toggle');
                RejectRegister($("#txtJigCodeECN").val());

                return false;
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabel">Comment:<input type="text" class="form-control" readonly id="txtJigcode" /></h4>
                </div>

                <div class="modal-body">
                    <textarea id="txtComment" class="form-control" name="textarea" rows="5"></textarea>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnComment" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Check Register Jig/Tool By J3 Up <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />


    <%-- ทำถึงหน้านี้  --%>

    <input type="hidden" id="hdDrawingName" />
    <input type="hidden" id="hdDesignReviewName" />
    <input type="hidden" id="hdDesignEstimateCostName" />
    <input type="hidden" id="hdDesignInspectionStandardName" />
    <input type="hidden" id="hdDesignRequsetSpecName" />
    <input type="hidden" id="hdDesignSpecSheetName" />

    <input type="hidden" id="hdRevision" />
    <input type="hidden" id="hdRank" />
    <input type="hidden" id="hdType" />
    <input type="hidden" id="hdWCCode" />
    <input type="hidden" id="hdTypeAttach" />

    <table id="example" class="table table-striped table-bordered" style="font-size: 12px">
        <thead>
            <tr>
                <th style="width: 10px"></th>
                <th>JigName</th>
                <th>JigCode</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Type</th>
                <th>Prepared</th>
                <th></th>
                <%--  <th></th>
                <th></th>--%>
            </tr>
        </thead>


    </table>

    <div id="modalRes" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog " style="width: 90%; height: 95%; overflow-y: auto">
            <div class="modal-content">
                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold">
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">

                        <div class="well form-horizontal " id="detail_jig">
                            <fieldset>
                                <!-- Form Name -->
                                <legend>More Information!!!!</legend>


                                <div class="row">
                                    <div class="col-md-6">
                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">Model</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                                    <input type="text" id="ddlModel" class="form-control" readonly />

                                                    <%--<select id="ddlModel" class="form-control btn btn-default" style="width: 100%">
                                            </select>--%>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">Jig Code</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtJigCode" type="text" class="form-control" placeholder="กรอก JigCode" readonly />
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">Jig Name</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtJigName" type="text" class="form-control" placeholder="กรอก JigName" readonly />
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">Revision</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                                    <input id="txtRev" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="XXX" maxlength="3" readonly />

                                                </div>
                                            </div>
                                        </div>


                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">Designer</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                                    <select id="ddlDesigner" class="form-control" disabled>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">Rank</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <select id="ddlRank" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option>A</option>
                                                        <option>B1</option>
                                                        <option>B2</option>
                                                        <option>C</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Register By</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-home"></i></span>
                                                    <select name="state" class="form-control selectpicker" id="ddlWC" disabled="disabled">
                                                    </select>
                                                    <select name="state" class="form-control selectpicker" id="ddlDep" disabled="disabled">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label class="col-md-12">Type Of Jig</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                                    <select id="ddlJigType" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="INS_JIG">INS_JIG</option>
                                                        <option value="CAMERA">CAMERA</option>
                                                        <option value="FA_MACHINE">FA_MACHINE</option>
                                                        <option value="INS_JIG">INS_JIG</option>
                                                        <option value="LINE_JIG">LINE_JIG</option>
                                                        <option value="MOLD_JIG">MOLD_JIG</option>
                                                        <option value="PCB_JIG">PCB_JIG</option>
                                                        <option value="PWB_JIG">PWB_JIG</option>
                                                        <option value="AGV">AGV</option>
                                                        <option value="SECOND_PROCESS">SECOND_PROCESS</option>
                                                        <option value="HEAD_INSPECTION">HEAD_INSPECTION</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">Jig Combo M, E </label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                                                    <select id="ddlMain" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="M">M</option>
                                                        <option value="E">E</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">Type of Product</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <select id="ddlTypeOfProduct" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="New_Model">New_Model</option>
                                                        <option value="Minor_Change">Minor_Change</option>
                                                        <option value="Current_Model">Current_Model</option>
                                                    </select>


                                                </div>
                                            </div>
                                        </div>


                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12 control-label">Phase Request</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <select id="ddlPhaseRequest" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option>Try0</option>
                                                        <option>MT1</option>
                                                        <option>MT2</option>
                                                        <option>MP</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Reason of Request</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <textarea id="txtReason" class="form-control"></textarea>

                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label class="col-md-12"></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <button type="button" id="btnApproveNewDesign" class="btn btn-primary"><i class="fa fa-check-circle"></i>Approve</button>
                                                <button type="button" id="btnReturnNewDesign" class="btn btn-default"><i class="fa fa-backward"></i>Return</button>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="col-md-12">Type Attach</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <select id="ddlTypeOfAttach" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="1">Drawing By CHT</option>
                                                        <option value="2">Drawing By Oversea</option>
                                                        <option value="3">Drawing By Supplier</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">DESIGN TIME(Mins)</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon">Designer</span>
                                                    <input id="txtDesignTime" type="number" class="form-control" style="width: 100%" readonly/>
                                                    <span class="input-group-addon" type="number">J3</span>
                                                    <input id="txtJ3" class="form-control" style="width: 100%"  />
                                                    <span class="input-group-addon">J4</span>
                                                    <input id="txtJ4" class="form-control" style="width: 100%" readonly />
                                                    <span class="input-group-addon">M1</span>
                                                    <input id="txtM1" class="form-control" style="width: 100%" readonly />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">EST.Cost Marking(KB)</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 100%" readonly />

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-063">
                                            &nbsp;&nbsp;&nbsp;<label id="lbFileName">COVER SHEET FOR  DRAWING DESIGN PDE-063 </label>
                                            <i class="fa fa-check-circle" id="lbStatusPDE063" style="color: #8b0707">[ NG ] </i>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" id="btnDrawing" style="width: 100%; text-align: left" class="btn btn-default"><i class="fa fa-file-pdf-o"></i>Stamp File Click </a>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" id="pde-037">
                                            <label class="col-md-12">JIG & TOOL DESIGN SPECIFICATION SHEET PDE-037 <i class="fa fa-check-circle" id="lbStatusPDE037" style="color: #8b0707">[ NG ]</i></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" id="btnSepcSheet" style="width: 100%; text-align: left" class="btn btn-default"><i class="fa fa-file-pdf-o"></i>Stamp File Click </a>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" id="pde-065">
                                            <label class="col-md-12">DESIGN REVIEW SHEET PDE-065 <i class="fa fa-check-circle" id="lbStatusPDE065" style="color: #8b0707">[ NG ]</i></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" id="btnDesignReview" style="width: 100%; text-align: left" class="btn btn-default"><i class="fa fa-file-pdf-o"></i>Stamp File Click </a>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" id="pde-055">
                                            <%--<label class="col-md-12">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 <i class="fa fa-check-circle" id="lbStatusPDE055" style="color: #8b0707">[ NG ] </i></label>--%>
       
        &nbsp;&nbsp;&nbsp;<label id="lbEstimateCostName">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 </label>
                                            <%--<i class="fa fa-check-circle" id="lbStatusPDE055" style="color: #8b0707">[ NG ] </i>--%>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadFileEstCost();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-054">
                                            <label class="col-md-12">INSPECTION STANDARD PDE-054 </label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadInspection();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-036">
                                            <label class="col-md-12">JIG REQUEST & SPECIFICATION SHEET PDE-036</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadJigRequestSpech();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="DivSendToCheck" style="display:none">
                                            <label class="col-md-12">SEND TO J4 CHECK</label>
                                            <div class="col-md-12 selectContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                                                    <select name="state" id="ddlSendingJ4Check" class="form-control selectpicker">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>



                            </fieldset>
                        </div>


                    </div>
                    <div class="modal-footer">
                    </div>
                </div>
            </div>

        </div>
    </div>

    <div id="modalResECN" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog" style="width: 70%; height: 95%; overflow-y: auto">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">

                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="well form-horizontal " style="display: none" id="detail_jig_ECN">
                            <fieldset>

                                <!-- Form Name -->
                                <legend>More Information !!!!</legend>

                                <div class="row">

                                    <div class="col-md-6">
                                        <!-- Text input-->
                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">MODEL</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                                    <input type="text" id="ddlModelECN" class="form-control" style="width: 100%" />




                                                </div>
                                            </div>
                                        </div>
                                        <!-- Text input-->
                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">JIG CODE</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>

                                                    <input id="txtJigCodeECN" placeholder="E31 PANEL PCB ASSY JIG" class="form-control" type="text" readonly="readonly">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">JIG NAME</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtJigNameECN" name="first_name" placeholder="QM4-5163-A01" class="form-control has-error" type="text">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">RANK</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                                    <input id="txtRankECN" placeholder="" class="form-control" type="text">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">REVISION</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <input id="txtRevECN" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">DESIGNER</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                                    <select name="state" class="form-control selectpicker" id="ddlDesignerECN">
                                                    </select>

                                                </div>
                                            </div>
                                        </div>


                                        <!-- Text input-->
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Register By</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-home"></i></span>
                                                    <select name="state" class="form-control selectpicker" id="ddlWCECN" disabled="disabled">
                                                    </select>
                                                    <select name="state" class="form-control selectpicker" id="ddlDepECN" disabled="disabled">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label class="col-md-12">ECN CATEGORY</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                                    <select name="state" class="form-control selectpicker" id="ddlECNCatgory">
                                                        <option value="0">---Please select---</option>
                                                        <option value="PDE_DESIGN_MISS">PDE_DESIGN_MISS</option>
                                                        <option value="MP_DRAWING_ECN">MP_DRAWING_ECN</option>
                                                        <option value="USER_REQUEST">USER_REQUEST</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12">DESIGN TIME</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <input id="txtEcnDesignTime" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" onkeyup="SetDelayECN(event);">
                                                    <span class="input-group-addon"><i>3D</i></span>
                                                    <input id="txt3DECN" class="form-control" style="width: 100%" readonly />
                                                    <span class="input-group-addon"><i>2D</i></span>
                                                    <input id="txt2DECN" class="form-control" style="width: 100%" readonly />

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">ESTIMATE COST MARKING(KB)</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <input id="txtEcnDesignCost" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12">File EST.Cost</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input type="hidden" id="FileEstCodt" />
                                                    <a href="#" onclick="downloadFileEstCost();" class="btn btn-default btn-sm">Download Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Reason of ECN</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <textarea id="txtReasonECN" class="form-control"></textarea>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12">SEND TO CHECK</label>
                                            <div class="col-md-8 selectContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                                                    <select name="state" id="ddlSendingCheckECN" class="form-control selectpicker">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>


                                        <div class="form-group">
                                            <label class="col-md-12">..</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <button id="btnApproveECN" class="btn btn-primary btn-lg"><i class="fa fa-check-circle"></i>Approve</button>
                                                <button id="btnReturnECN" class="btn btn-default btn-lg"><i class="fa fa-backward"></i>Return</button>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="col-md-12">Type Attach</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <select id="ddlTypeOfAttachECN" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="1">Drawing By CHT</option>
                                                        <option value="2">Drawing By Oversea</option>
                                                        <option value="3">Drawing By Supplier</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-063ECN">
                                            &nbsp;&nbsp;&nbsp;<label id="lbFileNameECN">COVER SHEET FOR  DRAWING DESIGN PDE-063 </label>
                                            <i class="fa fa-check-circle" id="lbStatusPDE063ECN" style="color: #8b0707">[ NG ] </i>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" id="btnDrawingECN" style="width: 100%; text-align: left" class="btn btn-default"><i class="fa fa-file-pdf-o"></i>Stamp File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-037ECN">
                                            <label class="col-md-12">JIG & TOOL DESIGN SPECIFICATION SHEET PDE-037 <i class="fa fa-check-circle" id="lbStatusPDE037ECN" style="color: #8b0707">[ NG ]</i></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" id="btnSepcSheetECN" style="width: 100%; text-align: left" class="btn btn-default"><i class="fa fa-file-pdf-o"></i>Stamp File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-065ECN">
                                            <label class="col-md-12">DESIGN REVIEW SHEET PDE-065 <i class="fa fa-check-circle" id="lbStatusPDE065ECN" style="color: #8b0707">[ NG ]</i></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" id="btnDesignReviewECN" style="width: 100%; text-align: left" class="btn btn-default"><i class="fa fa-file-pdf-o"></i>Stamp File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-055ECN">
                                            <%--<label class="col-md-12">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 <i class="fa fa-check-circle" id="lbStatusPDE055" style="color: #8b0707">[ NG ] </i></label>--%>
       
&nbsp;&nbsp;&nbsp;<label id="lbEstimateCostNameECN">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 </label>
                                            <%--<i class="fa fa-check-circle" id="lbStatusPDE055ECN" style="color: #8b0707">[ NG ] </i>--%>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadFileEstCost();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                      <%--  <div class="form-group" id="pde-055ECN">
                                            <label class="col-md-12">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 </label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadFileEstCost();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>--%>
                                        <div class="form-group" id="pde-054ECN">
                                            <label class="col-md-12">INSPECTION STANDARD PDE-054 </label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadInspection();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="pde-036ECN">
                                            <label class="col-md-12">JIG REQUEST & SPECIFICATION SHEET PDE-036</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-tv"></i></span>

                                                    <a href="#" onclick="downloadJigRequestSpech();" class="btn btn-default" style="width: 100%; text-align: left"><i class="fa fa-file-pdf-o"></i>Show File Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" id="DivSendToCheckECN">
                                            <label class="col-md-12">SEND TO J4 CHECK</label>
                                            <div class="col-md-12 selectContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                                                    <select name="state" id="ddlSendingJ4CheckECN" class="form-control selectpicker">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>



                            </fieldset>
                        </div>



                    </div>
                    <div class="modal-footer">
                    </div>
                </div>
            </div>

        </div>
    </div>

    <div class="modal fade" id="modalPDE-063" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 90%;">
            <div class="modal-content" style="height: 900px; overflow-y: auto">
                <div class="modal-header fixed-header">
                    <%-- <h5 class="modal-title" id="staticBackdropLabel">Modal title</h5>--%>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>

                    <div class="col-12">
                        <div style="display: inline-block;">
                            <button id="first" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-left">1</i></button>
                            <button id="prev" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-double-left"></i></button>
                            <button id="next" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-double-right"></i></button>

                            &nbsp; &nbsp;
        <span>Page: <span id="page_num"></span>/ <span id="page_count"></span></span>

                            <select id="selZoom" class="btn btn-default">
                                <option value="1">50%</option>
                                <option selected value="1.5">100%</option>
                                <option value="2">125%</option>
                                <option value="3">150%</option>
                            </select>
                            <select id="selMode" class="btn btn-warning">
                                <option value="0">Signature</option>
                                <option value="1">Comment</option>

                            </select>
                            <button id="btnExport" type="button" class="btn btn-default" onclick="ExportPDF();"><i class="fa fa-file-pdf-o"></i>Export</button>



                            <img style="cursor: pointer" id="im-sm" src="../../content/FilePicture/original-stamp.png" width="40" height="40" alt="Click me!" onclick="imSmall()" />
                            <img style="cursor: pointer" id="im-md" src="../../content/FilePicture/original-stamp.png" width="60" height="60" alt="Click me!" onclick="imMid()" />
                            <img style="cursor: pointer" id="im-big" src="../../content/FilePicture/original-stamp.png" width="100" height="100" alt="Click me!" onclick="imBig()" />


                        </div>
                    </div>


                    <div class="form-group">
                        <label for="favcolor">Select your favorite color:</label>
                        <input type="color" onchange="printColor(event)" value="#000000">

                        <label>Font size:</label>
                        <select id="selFontSize" class="btn btn-default">
                            <option value="7">7</option>
                            <option value="10">10</option>
                            <option value="12">12</option>
                            <option value="14">13</option>
                            <option value="16">16</option>
                        </select>
                    </div>



                    <textarea type="text" id="txtCommentFile" class="form-control" style="width: 40%" placeholder="Comment"></textarea>

                </div>
                <div class="modal-body" style="margin-top: 250px">
                    <canvas id="myCanvas" style="border: solid; border-block-color: #000000; cursor: crosshair"></canvas>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    <button id="save" type="button" class="btn btn-primary"><i class="fa fa-save"></i>Save</button>
                </div>
            </div>
        </div>
    </div>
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
    <script src="../../js/register/check-register.js"></script>
</asp:Content>
