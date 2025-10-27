<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ExportSending.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.ExportSending" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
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
        $(document).ready(function () {
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                }
            });
            $('body').on('click', '#selectAllCheckbox', function (item) {
                selectedItems = [];
                if (this.checked) { // check select status
                    $('.singleCheckbox').each(function () {
                        this.checked = true;
                        selectItem($(this).parent().next().text());
                    });
                } else {

                    $('.singleCheckbox').each(function () {
                        this.checked = false;
                        unselectItem(item);
                    });
                    selectedItems = [];
                }
            });
            $('body').on('click', '#btnExportSending', function (item) {

                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "ExportSending.aspx/exportSending",
                        data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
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

                            if (_data == "True") {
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
                                        window.open("/content/TempFile/Sending.xlsx");
                                        $('#btnExportSending').attr('disabled', 'disabled');
                                        $('#btnConfirm').removeAttr("disabled");
                                    }
                                });



                            }
                            else {
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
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
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            $('body').on('click', '#btnExportTDM', function (item) {

                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "ExportSending.aspx/exportTDM",
                        data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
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
                            if (_data == "True") {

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
                                        window.open("/content/TempFile/TDM.xlsx");
                                        $('#btnExportTDM').attr('disabled', 'disabled');
                                        $('#btnExportSending').removeAttr("disabled");

                                        $('#jsGrid').attr('disabled', 'disabled');
                                    }
                                }); 
                            }
                            else {
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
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
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            $('body').on('click', '#btnConfirm', function (item) {

                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "ExportSending.aspx/exportConfirm",
                        data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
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
                            if (_data == "True") {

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
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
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
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            bindData();
        });
        function bindData() {
            selectedItems = []
            $.ajax({
                type: "POST",
                url: "ExportSending.aspx/AjaxGetDataWaitIssuePRModify",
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
                    $("#rowsnum").empty();
                    $("#rowsnum").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
                            width: "100%",
                            inserting: false,
                            sorting: false,
                            data: _data,
                            paging: true,
                            pageSize: 20,
                            pageButtonCount: 10,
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
                                    headerTemplate: function () {
                                        return $("<input>").attr("type", "checkbox").attr("id", "selectAllCheckbox")
                                    },
                                    itemTemplate: function (_, item) {
                                        return $("<input>").attr("type", "checkbox").attr("class", "singleCheckbox")
                                        .prop("checked", $.inArray(item.firstName, selectedItems) > -1)
                                        .on("change", function () {
                                            $(this).is(":checked") ? selectItem($(this).parent().next().text()) : unselectItem($(this).parent().next().text());
                                        });
                                    },
                                    align: "center"
                                    , width: "5%"
                                },
                                { name: "ORDER_ID", type: "text", width: "15%", title: "ID", css: "h6" },
                                { name: "JIG_NAME", type: "text", width: "20%", title: "Jig Name", css: "h6" },
                                { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                                { name: "MODEL", type: "text", width: "10%", title: "Model", css: "h6" },
                                { name: "USE", type: "text", width: "10%", title: "Used W.C.", css: "h6" },
                                { name: "QTY", type: "text", width: "5%", title: "Qty", css: "h6" },
                                { name: "TYPE", type: "text", width: "5%", title: "Making", css: "h6" },
                                { name: "USERORDER", type: "text", width: "5%", title: "By", css: "h6" },


                            ]
                        });
                    });
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        var selectedItems = [];
        var selectItem = function (item) {
            var tempData = {};
            $.extend(tempData, {
                PRNUMBER: (item),

            });
            selectedItems.push(tempData);
            if ($(".singleCheckbox").length == $(".singleCheckbox:checked").length) {
                $("#selectAllCheckbox").prop("checked", true);
            } else {
                $("#selectAllCheckbox").prop("checked", false);
            }
        };
        var unselectItem = function (item) {
            var tempData = {};
            $.extend(tempData, {
                PRNUMBER: (item),

            });
            $.each(selectedItems, function (i) {
                if (selectedItems[i].PRNUMBER == item) {
                    selectedItems.splice(i, 1);
                    return false;
                }
            });

            selectedItems = $.grep(selectedItems, function (i) {
                return i !== item;
            });
            if (selectedItems.length == 0) {
                $('#selectAllCheckbox').attr('checked', false);
            }
            if ($(".singleCheckbox").length == $(".singleCheckbox:checked").length) {
                $("#selectAllCheckbox").prop("checked", true);
            } else {
                $("#selectAllCheckbox").prop("checked", false);
            }
        };
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ออกเอกสาร Sending & TDM <i class="glyphicon glyphicon-send"></i></div>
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
    <div style="color: #8b0707" id="rowsnum"></div>

   
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="PRNUMBER">PR</option>
                    <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>
                    <option value="USE">Use WC</option>

                </select>

                <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>

      <select id="ddlRowsNum" class="btn btn-default btn-sm" style="width: 10%">
                <option value="0">ทั้งหมด</option>
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="30">30</option>
            </select>
    <div>
          <%if (HttpContext.Current.Session["Brand"].ToString() == "Admin" )
              {

               %>

        <button type="button" id="btnExportTDM" class="btn btn-primary" data-toggle="modal" style="font-weight: bold">1. <i class="fa fa-file-excel-o"></i>&nbsp;โหลด TDM File </button>
        <button type="button" id="btnExportSending" class="btn btn-primary" data-toggle="modal" style="font-weight: bold;" disabled="disabled">2. <i class="fa fa-file-excel-o"></i>&nbsp;โหลด Sending File</button>
        <button type="button" id="btnConfirm" class="btn btn-primary" data-toggle="modal" style="font-weight: bold" disabled="disabled">3. <i class="fa fa-check-square-o"></i>&nbsp;Confirm File</button>
       
        <%} %>
         <%--<button type="button" id="btnCancel" class="btn btn-default" data-toggle="modal"><i class="fa fa-times-circle"></i>&nbsp;ยกเลิก</button>--%>
        <br />
        <br />
        กรุณา select รายการที่ทำการออกเอกสาร ก่อนกดปุ่ม
        <br />
       
    </div>
    <div id="jsGrid"></div>
</asp:Content>
