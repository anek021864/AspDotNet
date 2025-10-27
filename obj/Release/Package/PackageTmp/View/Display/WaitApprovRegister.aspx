<%@ Page Title="Approve Register Jig/Tool" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="WaitApprovRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Display.WaitApprovRegister" %>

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

        var CountNo = 0;
        function binData() {
            var result;

            $.ajax({
                type: "POST",
                url: "WaitApprovRegister.aspx/AjaxGetDatWaitApproveRegister",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '"}',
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
                    for (var i = 0; i < _data.length; i++) {
                        _data[i].index = i + 1;
                    }
                    if (sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin") {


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

                                         result = "<span>" + row.CHECKED + "(" + row.DATECHECK + ")" + "</span>";

                                         // 'sort', 'type' and undefined all just use the integer
                                         return result;
                                     }
                                 },

                                {

                                    "data": function (row, type, val, meta) { // can be null or undefined
                                        return "<button type='button' onclick = 'ApproveRegister(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-success btn-xs'><i class='fa fa-check-square'></i> Approve</button>"
                                    }
                                }
                                ,

                                {

                                    "data": function (row, type, val, meta) {

                                        return "<button type='button'  onclick = 'RejectRegister(" + '"' + row.JIG_CODE + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-eject'></i> Reject</button>"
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
                        //                 width: 40, css: "h6", align: "center", title: "No", itemTemplate: function (value) {
                        //                     return CountNo++;
                        //                 }
                        //             },
                        //            { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h6" },
                        //            { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h6" },
                        //           { name: "REV", type: "text", width: "3%", title: "Rev.", css: "h6" },
                        //           { name: "JIGRANK", type: "text", width: "4%", title: "Rank", css: "h6" },
                        //            {
                        //                title: "Prepared", type: "text", width: "auto", css: "h6",
                        //                itemTemplate: function (value, item) {
                        //                    var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                    var $customButton = $("<span>" + item.PREPARED + "(" + item.DATEPREPARED + ")" + "</span>")
                        //                        .text(item.Name)


                        //                    return $result.add($customButton);
                        //                }
                        //            },
                        //            {
                        //                title: "Checked", type: "text", width: "auto", css: "h6",
                        //                itemTemplate: function (value, item) {
                        //                    var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                    var $customButton = $("<span>" + item.CHECKED + "(" + item.DATECHECK + ")" + "</span>")
                        //                        .text(item.Name)


                        //                    return $result.add($customButton);
                        //                }
                        //            },

                        //              {

                        //                  itemTemplate: function (value, item) {
                        //                      var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                      var $customButton = $(" <button type='button' id='btnCheckRegister' class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-check-square'></i>&nbsp;Approved</button>")
                        //                          .text(item.Name)
                        //                          .click(function (e) {
                        //                              ApproveRegister(item.JIG_CODE);
                        //                              e.stopPropagation();
                        //                          });

                        //                      return $result.add($customButton);
                        //                  }
                        //              }, {

                        //                  itemTemplate: function (value, item) {
                        //                      var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                      var $customButton = $("  <button type='button'  id='btnRejectRegister' class='btn btn-warning btn-sm ' data-toggle='modal'  ><i class='fa fa-eject'></i>&nbsp;Reject</button>")
                        //                          .text(item.Name)
                        //                          .click(function (e) {
                        //                              ModalComment(item.JIG_CODE);
                        //                              e.stopPropagation();
                        //                          });

                        //                      return $result.add($customButton);
                        //                  }
                        //              }


                        //        ]
                        //    });
                        //});

                    }
                    else {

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

                                         result = "<span>" + row.CHECKED + "(" + row.DATECHECK + ")" + "</span>";

                                         // 'sort', 'type' and undefined all just use the integer
                                         return result;
                                     }
                                 },

                                {

                                    "data": function (row, type, val, meta) { // can be null or undefined
                                        return "<i class='fa fa-user'>Wait->Manager</i>"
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
                        //            {
                        //                title: "Checked", type: "text", width: "auto",
                        //                itemTemplate: function (value, item) {
                        //                    var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                    var $customButton = $("<span>" + item.CHECKED + "(" + item.DATECHECK + ")" + "</span>")
                        //                        .text(item.Name)


                        //                    return $result.add($customButton);
                        //                }
                        //            },

                        //              {
                        //                  width: "auto",
                        //                  itemTemplate: function (value, item) {
                        //                      var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                      var $customButton = $("<i class='fa fa-user'>Wait->Manager</i>")
                        //                          .text(item.Name)
                        //                          .click(function (e) {
                        //                              e.stopPropagation();
                        //                          });

                        //                      return $result.add($customButton);
                        //                  }
                        //              }


                        //        ]
                        //    });
                        //});
                    }


                    $("#tbbeforeRegister").append(result);
                    $("#modalMsgLoading").modal('toggle');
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
        function ApproveRegister(JigCode) {

            if (confirm("Please Check Drawing Paper and Data in System befor Approve \r\n Are you sure?") == false) {
                return false;
            }
            $.ajax({
                type: "POST",
                url: "WaitApprovRegister.aspx/AjaxApproveRegister",
                data: '{JigCode: "' + JigCode + '",Status: "' + "WaitAttach" + '",ApproveBy: "' + sessionStorage.Empno + '"}',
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
                            text: " Approve เรียบร้อยแล้ว",
                            type: "success",
                            dangerMode: true,
                            confirmButtonClass: "btn-success",
                            confirmButtonText: "OK"
                        },

                         function () {
                             binData();
                             // window.location = "../../View/Display/WaitApprovRegister.aspx";
                         });

                    }
                    else {
                        toastr.error("ไม่สามารถ Approve กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (confirm("Are you sure?") == false) {
                return false;
            }
            $.ajax({
                type: "POST",
                url: "WaitApprovRegister.aspx/AjaxRejectRegister",
                data: '{JigCode: "' + JigCode + '",Status: "' + "Rejected" + '",Remark: "' + $("#txtComment").val() + '"}',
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
                            text: " Reject เรียบร้อยแล้ว",
                            type: "success",
                            dangerMode: true,
                            confirmButtonClass: "btn-success",
                            confirmButtonText: "OK"
                        },

                         function () {
                             binData();
                             //  window.location = "../../View/Display/WaitApprovRegister.aspx";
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
        }

        $(document).ready(function () {
            binData();
            $('body').on('click', '#btnComment', function () {

                if (confirm("Are you sure?") == false) {
                    return false;
                }
                var jigcode = $("#txtJigcode").html().toString();
                RejectRegister(jigcode);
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
                    <h4 class="modal-title" id="myModalLabel">Comment:<span id="txtJigcode" /></h4>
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

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :อนุมัติข้อมูลการลงทะเบียน Jig/Tool โดย Manager<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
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
                <th>Checked</th>
                <th></th>
                <th></th>

            </tr>
        </thead>


    </table>


</asp:Content>
