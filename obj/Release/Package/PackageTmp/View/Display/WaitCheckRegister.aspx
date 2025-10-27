<%@ Page Title="Cheked Register Jig/Tool" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="WaitCheckRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Display.WaitCheckRegister" %>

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
      <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">

       
        var CountNo = 0;

        function BinData()
        {
            $.ajax({
                type: "POST",
                url: "WaitCheckRegister.aspx/AjaxGetDatWaitCheckRegister",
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
                                     return "<button type='button' onclick = 'SeeMore(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-default btn-xs'><i class='fa fa-info'></i> SeeMore</button>"
                                 }
                             }
                                ,
                                {

                                    "data": function (row, type, val, meta) { // can be null or undefined
                                        return "<button type='button' onclick = 'CheckRegister(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-success btn-xs'><i class='fa fa-check-square'></i> Check</button>"
                                    }
                                }
                                ,

                                {

                                    "data": function (row, type, val, meta) {  
                                   
                                        return "<button type='button'  onclick = 'RejectRegister(" + '"' + row.JIG_CODE + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-eject'></i> Reject</button>"
                                    }}
                            ]
                        }); 
                       
                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "WaitCheckRegister.aspx/AjaxGetDatPrapareRegister",
                            data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '"}',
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
                                        {
                                            "targets": 0,
                                            "data": function (row, type, val, meta) {
                                                var result;
 

                                                // 'sort', 'type' and undefined all just use the integer
                                                return "";
                                            }
                                        },

                                        {

                                            "data": function (row, type, val, meta) { // can be null or undefined
                                                return "<i class='fa fa-user'></i>Wait->&nbsp;" + row.CHECKBY + ""
                                            }
                                        }
                                        ,

                                        {

                                            "data": function (row, type, val, meta) {

                                                return ""
                                            }
                                        }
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

                    //$.each(_data, function (_data, value) {

                    //    result += "<tr>";
                    //    result += "<td>" + _data + "</td>";
                    //    result += "<td>" + value.JIG_CODE + "</td>";
                    //    result += "<td>" + value.JIG_NAME + "</td>";
                    //    result += "<td>" + value.REV + "</td>";
                    //    result += "<td>" + value.JIGRANK + "</td>";
                    //    result += "<td>" + value.PREPARED + "</td>";
                    //    result += "<td>" + value.DATEPREPARED + "</td>";
                    //    var jigcode = (value.JIG_CODE).toString();
                    //    result += "<td>" + "  <button type='button' id='btnCheckRegister' class='btn btn-success btn-sm ' data-toggle='modal' onclick='CheckRegister(" + '"' + value.JIG_CODE + '"' + ");'><i class='fa fa-check-square'></i>&nbsp;Checked</button>" + "</td>";
                    //    result += "<td>" + "  <button type='button'  id='btnRejectRegister' class='btn btn-warning btn-sm ' data-toggle='modal'  onclick='ModalComment(" + '"' + value.JIG_CODE + '"' + ");' ><i class='fa fa-eject'></i>&nbsp;Reject</button>" + "</td>";

                    //    result += "</tr>";

                    //});
                    //$("#tbbeforeRegister").append(result);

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

        function SeeMore(JigCode)
        {
            setModel();
            setWC();
            setDep($("#ddlWC").val());
            $("#modalRes").modal();
        }
        function CheckRegister(JigCode) {

            if (confirm("คุณได้ตรวจสอบ Drawing ที่เป็น Paper และ ข้อมูลในระบบ ถูกต้องแล้วหรือไม่ ?") == false) {
                return false;
            }
            $.ajax({
                type: "POST",
                url: "WaitCheckRegister.aspx/AjaxCheckRegister",
                data: '{JigCode: "' + JigCode + '",Status: "' + "Checked" + '"}',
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
                    _data = $.parseJSON(_data);

                    if (_data == true) { 
                        $("#modalOrder").modal("toggle");
                        swal({
                            title: "ข้อความแจ้งเตือนจากระบบ",
                            text: "  เช็ค Jig/Tool เรียบร้อยแล้ว",
                            type: "success",
                            dangerMode: true,
                            confirmButtonClass: "btn-success",
                            confirmButtonText: "OK"
                        },

                         function () {
                             BinData();
                            // window.location = "../../View/Display/WaitCheckRegister.aspx";
                         });
                      
                    }
                    else {
                        toastr.error("ไม่สามารถลงทะเบียนได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                url: "WaitCheckRegister.aspx/AjaxGetModel",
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
                    alert(errorThrown);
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
                url: "WaitCheckRegister.aspx/AjaxGetWC",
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
                url: "WaitCheckRegister.aspx/AjaxGetDepartment",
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
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                    $("#ddlDesigner").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        $(document).ready(function () {
            BinData();
            $('body').on('click', '#btnComment', function () {

                if (confirm("Are you sure?") == false) {
                    return false;
                }
                $.ajax({
                    type: "POST",
                    url: "WaitCheckRegister.aspx/AjaxRejectRegister",
                    data: '{JigCode: "' + $("#txtJigcode").val() + '",Status: "' + "Rejected" + '",Remark: "' + $("#txtComment").val() + '"}',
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
                        _data = $.parseJSON(_data);

                        if (_data == true) {
                            $("#modalReject").modal("toggle");
                            swal({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "  Reject Jig/Tool เรียบร้อยแล้ว",
                                type: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK"
                            },

                             function () {
                                 BinData();
                                 //  window.location = "../../View/Display/WaitCheckRegister.aspx";
                             });

                        }
                        else {
                            toastr.error("ไม่สามารถ reject กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    }
                });
            });
            $("#jsGrid").jsGrid({ 
                //....................... Load Data ........................................
                onDataLoading: function (args)// before controller.loadData
                {

                    LoadingAnimationStart(LoadingAnimationAfterStartTime, "Data Loading  ....");

                },
                onDataLoaded: function (args) // on done of controller.loadData
                {
                    $("#lblUpdateDataOn").show();
                    $("#lblUpdateDataOn").text('Load data on :' + moment().format("DD-MM-YYYY HH:mm:ss"));
                    LoadingAnimationStop();

                },
                //......................................................................... 
                //..................... On Chang Page ......................................
                onRefreshing: function (args) {

                    CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                },
                //...........................................................................
            });

          






            
        });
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
                    <h4 class="modal-title" id="myModalLabel">Comment:<input type="text" class="form-control" readonly id="txtJigcode" /></h4>
                </div>

                <div class="modal-body">
                    <textarea id="txtComment" class="form-control" name="textarea" rows="5"></textarea>

                </div>
                <div class="modal-footer">
                   
                    <button type="button"  class="btn btn-default" data-dismiss="modal" >ยกเลิก</button>
                    <button type="button" id="btnComment" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System :ตรวจสอบข้อมูลการลงทะเบียน Jig/Tool โดย J3 Up<i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    <br />
        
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
                <th></th>
                <th></th>

            </tr>
        </thead>


    </table>
       
     <div id="modalRes" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">
                   
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">

                         <div class="well form-horizontal " id="detail_jig">
        <fieldset>

            <!-- Form Name -->
            <legend>ข้อมูลเพิ่มเติม</legend>


            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Model</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <select id="ddlModel" class="form-control btn btn-default" style="width: 100%">
                        </select>

                    </div>
                </div>
            </div>
            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Code</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtJigCode" type="text" class="form-control" placeholder="กรอก JigCode" />
                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Name</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtJigName" type="text" class="form-control" placeholder="กรอก JigName" />
                    </div>
                </div>
            </div>

            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Revision</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <input id="txtRev" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="XXX" style="width: 30%" maxlength="3" />

                    </div>
                </div>
            </div>


            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Designer</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <select id="ddlDesigner" class="form-control btn btn-default" style="width: 50%">
                        </select>

                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Rank</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <select id="ddlRank" class="form-control btn btn-default" style="width: 40%">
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
            <div class="form-group">
                <label class="col-md-4 control-label">Register By</label>
                <div class="col-md-4 inputGroupContainer">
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
                <label class="col-md-4 control-label">Type Of Jig</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-user"></i></span>

                        <select id="ddlJigType" class="form-control btn btn-default" style="width: 40%">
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
                        </select>

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Jig Combo M, E </label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                        <select id="ddlMain" class="form-control btn btn-default" style="width: 40%">
                            <option value="0">กรุณาเลือก</option>
                            <option value="M">M</option>
                            <option value="E">E</option>
                        </select>

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Type of Product</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <select id="ddlTypeOfProduct" class="form-control btn btn-default" style="width: 50%">
                            <option value="0">กรุณาเลือก</option>
                            <option value="New_Model">New_Model</option>
                            <option value="Minor_Change">Minor_Change</option>
                            <option value="Current_Model">Current_Model</option>
                        </select>


                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Type Attach</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlTypeOfAttach" class="form-control btn btn-default" style="width: 50%">
                            <option value="0">กรุณาเลือก</option>
                            <option value="1">Drawing_CHT</option>
                            <option value="2">Drawing_Japan_CVN</option>
                            <option value="3">Spec_Sheet [Supplier Design ]</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Design Time(Mins)</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtDesignTime" type="text" class="form-control" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" placeholder="100" style="width: 100%" />
                          <span class="input-group-addon"><i>3D</i></span>
                        <input id="txt3D" class="form-control" style="width: 100%" readonly />
                        <span class="input-group-addon"><i>2D</i></span>
                        <input id="txt2D" class="form-control" style="width: 100%" readonly />
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">EST.Cost Marking(KB)</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)"  placeholder="100" style="width: 100%" />
                      
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="col-md-4 control-label">Phase Request</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlPhaseRequest" class="form-control btn btn-default" style="width: 50%">
                            <option value="0">กรุณาเลือก</option>
                            <option>Try0</option>
                            <option>MT1</option>
                            <option>MT2</option>
                            <option>MP</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Reason of Request</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <textarea id="txtReason" class="form-control"></textarea>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Sending Check</label>
                <div class="col-md-6 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                        <select name="state" id="ddlSendingCheck" class="form-control selectpicker">
                        </select>
                    </div>
                </div>
            </div>



            <!-- radio checks -->
            <div class="form-group">
                <label class="col-md-4 control-label">Do you accept ?</label>
                <div class="col-md-4">
                    <div class="radio">
                        <label>
                            <input type="checkbox" name="hosting" value="yes" id="terms" />
                            ยอมรับเงือนไข และยืนยันข้อมูลการลงทะเบียน
                        </label>

                    </div>

                </div>
            </div>



            <!-- Success message -->
            <div class="alert alert-success" role="alert" id="success_message">Success <i class="glyphicon glyphicon-thumbs-up"></i>Thank you for registering,</div>

            <!-- Button -->
            <div class="form-group">
                <label class="col-md-4 control-label"></label>
                <div class="col-md-6">
                    <button type="button" id="btnSaveRegis" class="btn btn-primary">ลงทะเบียน <span class="glyphicon glyphicon-send"></span></button>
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
   

</asp:Content>
