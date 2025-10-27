<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ManagementTotalOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ManagementTotalOrder" %>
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
        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "ManagementTotalOrder.aspx/AjaxGetDataTotalOrder",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
                            width: "50%",

                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,
                            paging: false,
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
                                      width: 5, align: "center", title: "No", itemTemplate: function (value) {
                                         return CountNo++;
                                     }
                                 },

                                    { name: "MODEL", type: "text",   title: "Model", },
                                    { name: "TOTAL", type: "text",   title: "Total", },


                                  {

                                     itemTemplate: function (value, item) {
                                          var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                          var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                              .text(item.Name)
                                              .click(function (e) {
                                                 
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
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div style="color: #8b0707" id="countListOrder"></div>
    <div id="jsGrid"></div>
</asp:Content>
