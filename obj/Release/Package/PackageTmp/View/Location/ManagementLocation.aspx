<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ManagementLocation.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Location.ManagementLocation" %>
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
            $('body').on('click', '#btnAddLocation', function () {
 
                $('#modalRes').modal();
            });
            $('body').on('click', '#btnSave', function () {
                $.ajax({
                    type: "POST",
                    url: "ManagementLocation.aspx/InsertLocation",
                    data: '{Model: "' + $("#txtModel").val() + '",Cell: "' + $("#txtCell").val() + '"}',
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
                                    window.location = "../../View/Location/ManagementLocation.aspx";
                                }
                            });
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });

            });


            
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {

                    $.ajax({
                        type: "POST",
                        url: "ManagementLocation.aspx/AjaxGetLocation",
                        data: '{_Model: "' + $("#txtSearch").val() + '"}',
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
                            $("#modalMsgLoading").modal('toggle');
                            countWaitcheck = _data.length;
                            $("#countCheckStock").empty();
                            $("#countCheckStock").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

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

                                            { name: "MODEL", type: "text", title: "Model", },
                                            { name: "CELL", type: "text", title: "Cell", },


                                          {

                                              itemTemplate: function (value, item) {
                                                  var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                                  var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-trash'></i>&nbsp;ลบ</button>")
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
                }
            });







            $.ajax({
                type: "POST",
                url: "ManagementLocation.aspx/AjaxGetLocation",
                data: '{_Model: "' + "0" + '"}',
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
                    $("#modalMsgLoading").modal('toggle');
                    countWaitcheck = _data.length;
                    $("#countCheckStock").empty();
                    $("#countCheckStock").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
                            width: "100%",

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

                                    { name: "MODEL", type: "text", title: "Model", css: "h6" },
                                    { name: "CELL", type: "text", title: "Cell", css: "h6" },


                                  {

                                      itemTemplate: function (value, item) {
                                          var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                          var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-trash'></i>&nbsp;ลบ</button>")
                                              .text(item.Name)
                                              .click(function (e) {

                                                  if (!confirm("Are you sure ?")) {
                                                      return false;
                                                  }

                                                  $.ajax({
                                                      type: "POST",
                                                      url: "ManagementLocation.aspx/DeleteLocation",
                                                      data: '{Model: "' + item.MODEL + '",Cell: "' + item.CELL + '"}',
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
                                                              alert("Delete complete !");
                                                              window.location = "../../View/Location/ManagementLocation.aspx";
                                                          }
                                                      },
                                                      error: function (XMLHttpRequest, textStatus, errorThrown) {

                                                      }
                                                  });
                                                  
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
    <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : จัดการพื้นที่การใช้งาน <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
      <div id="modalRes" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">
                        กรุณากรอกข้อมูลให้ถูกต้อง และครบถ้วน !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">


                        <div class="form-horizontal ">
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Model :</label>
                                <div class="col-sm-10">
                                    <input id="txtModel" type="text" class="form-control"  style="width: 200px" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Cell :</label>
                                <div class="col-sm-10">
                                    <input id="txtCell" type="text" class="form-control" style="width: 200px"  />

                                </div>
                            </div>

                      
                        </div>



                    </div>
                    <div class="modal-footer">
                        <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">ยกเลิก</button>
                        <button type="button" id="btnSave" class="btn btn-primary">เพิ่มข้อมูล</button>
                    </div>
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
     <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group"> 
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search by Model......" style="width: 300px">
                    
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
      <button type="button" id="btnAddLocation" class="btn btn-primary" data-toggle="modal" style="font-weight:bold"><i class="fa fa-plus-square"></i>&nbsp;เพิ่ม Location</button>
     <div style="color: #8b0707" id="countCheckStock"></div>
    <div id="jsGrid"></div>
</asp:Content>
