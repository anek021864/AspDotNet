<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReportBudget.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Sumary.ReportBudget" %>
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

        function getYearBudget()
        {

            $.ajax({
                type: "POST",
                url: "ReportBudget.aspx/AjaxGetYearBudget",
                contentType: "application/json; charset=utf-8",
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
                   
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlYearBudget").empty(); 
                    $.each(_data, function (_data, value) {
                        $("#ddlYearBudget").append('<option value=' + value.DATEADD + '>' + value.DATEADD + '</option>');
                    });


                    $("#ddlYearBudget").val(moment().format('YYYY'));
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
       
        }

        function getBuudget(Year)
        {
            $.ajax({
                type: "POST",
                url: "ReportBudget.aspx/AjaxGetBudget",
                data: '{budgetYear: "' + Year + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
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
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (_data.length > 0) {

                        $(function () {
                            $("#jsGrid").jsGrid({
                                width: "100%",

                                inserting: false,
                                sorting: true,
                                paging: true,
                                data: _data,
                                paging: true,
                                pageIndex: 1,
                                pageSize: 50,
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

                                     { name: "MODEL", type: "text", validate: "required", width: "20%", title: "Model" },
                                     { name: "COUNTORDER", type: "text", width: "auto", title: "Count Order" },
                                       { name: "AMOUNT", type: "text", width: "auto", title: "Amount" },
                                         { name: "USEAMOUNT", type: "text", width: "auto", title: "Use Amount" },
                                   {
                                       type: "text", title: "Balance", itemTemplate: function (value, item) {

                                           return (item.AMOUNT - item.USEAMOUNT).toFixed(2);
                                       }

                                   }

                                ]
                            });
                        });
                    }
                    else {
                        toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            }); 
        }

        $(document).ready(function () {
            $("#ddlYearBudget").change(function () {

                getBuudget($("#ddlYearBudget").val());
                
            });

            getYearBudget();
            getBuudget(moment().format('YYYY'));
          
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : สรุปการใช้ Budget ของแต่ละ Model  <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
     
        เลือกปีการสั่งซื้อ : <select id="ddlYearBudget" class="btn btn-default btn-sm" style="width: 20%"> 
                
            </select>
    <div id="jsGrid"></div>
</asp:Content>
