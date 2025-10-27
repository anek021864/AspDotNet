<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MgnApproveScrap.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Scrap.MgnApproveScrap" %>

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
        var files;
        var Search = [];
        var infoPage;
        var pageLength;
        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "MgnApproveScrap.aspx/AjaxGetDataWaitCheckScrap",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '",WC: "' + sessionStorage.WC + '",Dept: "' + sessionStorage.Depcode + '"}',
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
                    //$(function () {
                    //    $("#jsGrid").jsGrid({
                    //        width: "100%",

                    //        inserting: false,
                    //        sorting: false,
                    //        paging: true,
                    //        data: _data,
                    //        paging: true,
                    //        pageSize: 15,
                    //        pageButtonCount: 5,
                    //        pagerContainer: null,
                    //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //        pagePrevText: "ก่อนหน้า",
                    //        pageNextText: "ถัดไป",
                    //        pageFirstText: "หน้าแรก",
                    //        pageLastText: "หน้าสุดท้าย",
                    //        pageNavigatorNextText: "&#8230;",
                    //        pageNavigatorPrevText: "&#8230;",

                    //        onRefreshing: function (args) {

                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },

                    //        fields: [
                    //            {
                    //                headerTemplate: function () {
                    //                    return $("<input>").attr("type", "checkbox").attr("id", "selectAllCheckbox")
                    //                },
                    //                itemTemplate: function (_, item) {
                    //                    return $("<input>").attr("type", "checkbox").attr("class", "singleCheckbox")
                    //                        .prop("checked", $.inArray(item.firstName, selectedItems) > -1)
                    //                        .on("change", function () {
                    //                            $(this).is(":checked") ? selectItem($(this).parent().next().text()) : unselectItem($(this).parent().next().text());
                    //                        });
                    //                },
                    //                align: "center",
                    //                width: 50
                    //            },

                    //            { name: "STOCK_ID", type: "text", width: "15%", title: "ID", css: "h6" },
                    //            { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                    //            { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                    //            { name: "REV_INSTOCK", type: "text", width: "5%", title: "Rev.", css: "h6" },
                    //            { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },
                    //            { name: "WC_INSTOCK", type: "text", width: "5%", title: "WC", css: "h6" },
                    //            { name: "DEPT_ABB_NAME", type: "text", width: "10%", title: "Dept", css: "h6" },
                    //            { name: "SCRAP_BY", type: "text", width: "10%", title: "Scrap By", css: "h6" },
                    //            { name: "CHECKSCRAP_BY", type: "text", width: "10%", title: "Check By", css: "h6" },
                    //            { name: "STATUS_STOCK", type: "text", title: "Status", css: "h6" },



                    //        ]
                    //    });
                    //});

                    var table = $('#example').DataTable({

                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'B><'col-sm-4'f>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'DataScrap',

                        }],
                        'columnDefs': [
                            {
                                'targets': 0,
                                'checkboxes': {
                                    'selectRow': true
                                }
                            }
                        ],
                        'select': {
                            'style': 'multi'
                        },
                        "pageLength": 10,
                        data: _data,
                        columns: [
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            { "data": "STOCK_ID" },
                            { "data": "STOCK_ID" },
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            { "data": "REMARK" },
                            { "data": "REV_INSTOCK" },
                            { "data": "JIGRANK" },
                            { "data": "WC_INSTOCK" },
                            { "data": "DEPT_ABB_NAME" },
                            { "data": "STATUS_STOCK" },
                            { "data": "SCRAP_BY" },
                            { "data": "CHECKSCRAP_BY" },
                            


                        ]
                    });
                    $("div.toolbar").html('<button type="button" id="btnApproveScrap" class="btn btn-success" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;Approve Scrap</button><br/> กรุณา select รายการที่ทำการตรวจเช็คก่อนนะครับ');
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
            $('body').on('click', '#btnApproveScrap', function (item) {


                if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                    if (sessionStorage.Brand == "M1") {

                    }
                    else {
                        alert("ไม่อนุญาติให้ใช้งาน");
                        return false;
                    }
                } else {
                    alert("ไม่อนุญาติให้ใช้งาน");
                    return false;
                }
                var listData = [];
                // var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                table = $('#example').DataTable();
                var rows_selected = table.column(0).checkboxes.selected();

                // Iterate over all selected checkboxes
                $.each(rows_selected, function (index, rowId) {
                    var tempData = {};

                    $.extend(tempData, {
                        STOCK_ID: (rowId),
                        STATUS_STOCK: "",
                        MEMBER_SCRAP: (sessionStorage.Empno),
                        DATESCRAP: (""),
                        REMARK: $("#txtReason").val(),
                    });
                    listData.push(tempData)

                });

               // var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (listData.length > 0) {
                    if (confirm("Are you sure !!!!!!!!!!!!!!!!")) {

                        $.ajax({
                            type: "POST",
                            url: "MgnApproveScrap.aspx/ApproveScrap",
                            data: "{CheckScrap: " + JSON.stringify(listData) + ",MemberLogin: '" + sessionStorage.Empno + "'}",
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
                                            window.location = "../../View/Scrap/MgnApproveScrap.aspx";
                                        }
                                    }); 
                                }


                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                                alert(errorThrown);
                                $("#modalMsgLoading").modal('toggle');
                            }

                        });
                    }
                }
                else {
                    alert("Please select list !!!!!");
                }
            });

            $('body').on('click', '#btnCancel', function (item) {
                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var listData = [];
                    // var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                    table = $('#example').DataTable();
                    var rows_selected = table.column(0).checkboxes.selected();

                    // Iterate over all selected checkboxes
                    $.each(rows_selected, function (index, rowId) {
                        var tempData = {};

                        $.extend(tempData, {
                            STOCK_ID: (rowId),
                            STATUS_STOCK: "",
                            MEMBER_SCRAP: (sessionStorage.Empno),
                            DATESCRAP: (""),
                            REMARK: $("#txtReason").val(),
                        });
                        listData.push(tempData)

                    });

                    $.ajax({
                        type: "POST",
                        url: "MgnApproveScrap.aspx/CancelScrap",
                        data: "{CheckScrap: " + JSON.stringify(listData) + "}",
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
                                        window.location = "../../View/Scrap/MgnApproveScrap.aspx";
                                    }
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

            $('body').on('click', '#btnSearch', function (item) {
                $.ajax({
                    type: "POST",
                    url: "MgnApproveScrap.aspx/AjaxGetDataWaitCheckScrap",
                    data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '",WC: "' + sessionStorage.WC + '",Dept: "' + sessionStorage.Depcode + '"}',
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
                        //$  //$(function () {
                        //    $("#jsGrid").jsGrid({
                        //        width: "100%",

                        //        inserting: false,
                        //        sorting: false,
                        //        paging: true,
                        //        data: _data,
                        //        paging: true,
                        //        pageSize: 15,
                        //        pageButtonCount: 5,
                        //        pagerContainer: null,
                        //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                        //        pagePrevText: "ก่อนหน้า",
                        //        pageNextText: "ถัดไป",
                        //        pageFirstText: "หน้าแรก",
                        //        pageLastText: "หน้าสุดท้าย",
                        //        pageNavigatorNextText: "&#8230;",
                        //        pageNavigatorPrevText: "&#8230;",

                        //        onRefreshing: function (args) {

                        //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                        //        },

                        //        fields: [
                        //            {
                        //                headerTemplate: function () {
                        //                    return $("<input>").attr("type", "checkbox").attr("id", "selectAllCheckbox")
                        //                },
                        //                itemTemplate: function (_, item) {
                        //                    return $("<input>").attr("type", "checkbox").attr("class", "singleCheckbox")
                        //                        .prop("checked", $.inArray(item.firstName, selectedItems) > -1)
                        //                        .on("change", function () {
                        //                            $(this).is(":checked") ? selectItem($(this).parent().next().text()) : unselectItem($(this).parent().next().text());
                        //                        });
                        //                },
                        //                align: "center",
                        //                width: 50
                        //            },

                        //            { name: "STOCK_ID", type: "text", width: "15%", title: "ID", css: "h6" },
                        //            { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                        //            { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                        //            { name: "REV_INSTOCK", type: "text", width: "5%", title: "Rev.", css: "h6" },
                        //            { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },
                        //            { name: "WC_INSTOCK", type: "text", width: "5%", title: "WC", css: "h6" },
                        //            { name: "DEPT_ABB_NAME", type: "text", width: "10%", title: "Dept", css: "h6" },
                        //            { name: "SCRAP_BY", type: "text", width: "10%", title: "Scrap By", css: "h6" },
                        //            { name: "CHECKSCRAP_BY", type: "text", width: "10%", title: "Check By", css: "h6" },
                        //            { name: "STATUS_STOCK", type: "text", title: "Status", css: "h6" },



                        //        ]
                        //    });
                        //});

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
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
        });


        var selectedItems = [];

        var selectItem = function (item) {
            var tempData = {};
            $.extend(tempData, {
                STOCK_ID: (item),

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
                STOCK_ID: (item),

            });
            $.each(selectedItems, function (i) {
                if (selectedItems[i].STOCK_ID == item) {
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
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : อนุมัติรายการทิ้ง Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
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
    <div class="row" style="display:none">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>
                    <option value="JIGRANK">Rank</option>
                    <option value="WC_INSTOCK">WC</option>
                    <option value="MEMBER_SCRAP">Scrap by(EMPNO)</option>


                </select>
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-default" type="button" id="btnSearch">
                            <i class="fa fa-search"></i>Click
                        </button>
                        <asp:LinkButton CssClass="btn btn-success" ID="LinkButtonExcel" OnClick="LinkButtonExcel_Click" runat="server"><i class="fa fa-file"></i>&nbsp;&nbsp;Excel Click</asp:LinkButton>
                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>

    <div style="color: #8b0707" id="rowsnum"></div>
 <%--   <div style="border-width: 1px; border-style: dotted; padding: 10px">

     
        &nbsp;<h4><b style="color: #8b0707">กรุณา select รายการที่ทำการตรวจเช็คก่อนนะครับ</b></h4>
    </div>--%>
    
      <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
            <thead>
                <tr>
                    <th style="width:5%">All</th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Reason</th>
                    <th style="width:5%">Rev</th>
                    <th style="width:5%">Rank</th>
                    <th>WC.</th>
                    <th>Dept</th> 
                    <th>Status</th>
                    <th>Scrap By</th>
                     <th>Check By</th>
                </tr>
                <tr id="tbl_header1">
                    <th>#</th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                     <th>Reason</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>WC.</th>
                    <th>Dept</th> 
                    <th>Status</th>
                    <th>Scrap By</th>
                       <th>Check By</th>
                </tr>
            </thead>
        </table>
    <asp:GridView ID="GridView1" runat="server"></asp:GridView>
</asp:Content>
