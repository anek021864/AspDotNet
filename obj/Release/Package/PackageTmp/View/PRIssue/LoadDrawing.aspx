<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="LoadDrawing.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.LoadDrawing" %>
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
            $.ajax({
                type: "POST",
                url: "LoadDrawing.aspx/AjaxGetDrawing", 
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#rowsnum").empty();
                    $("#rowsnum").append("จำนวนทั้งหมด: " + _data.length + " รายการ");

                    $(function () {

                        $("#jsGrid").jsGrid({
                            width: "100%",
                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,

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
                                    width: 40, align: "center", title: "No", width: "5%", css: "h6", itemTemplate: function (value) {
                                        return CountNo++;
                                    }
                                },

                                { name: "JIG_NAME", type: "text", validate: "required", width: "25%", title: "Jig Name", css: "h6" },
                                { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                                { name: "QTY", type: "text", width: "5%", title: "Qty", css: "h6" },
                                { name: "FIRST_NAME", type: "text", title: "OrderBy", css: "h6" },
                                { name: "MODEL", type: "text", title: "Model", css: "h6" },
                                { name: "AMOUNT", type: "text", title: "AMOUNT", css: "h6" },
                                { name: "DATEORDER", type: "text", title: "DATEORDER", width: "10%", css: "h6" }



                            ]
                        });
                    });



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            }); 
            $('body').on('click', '#prLoadInsFile', function () {
                $.ajax({
                    type: "POST",
                    url: "LoadDrawing.aspx/GetInspection",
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
                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');




                            window.open("/content/FileTemplete/INS_FILE.zip");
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

                                }
                            });
                          
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest);
                    }
                });
            });
            
            $('body').on('click', '#prLoadDrawing', function () {
                $.ajax({
                    type: "POST",
                    url: "LoadDrawing.aspx/GetDrawing", 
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
                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            window.open("/content/FileTemplete/FileDrawing.zip");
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

                                }
                            });
                          
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest);
                    }
                });
            });
        });
  
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : Download Drawing <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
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
        <div class="col-md-9 col-md-push-3" style="border: 1px dotted #000000">
           
           
        </div>
        <div class="col-md-3 col-md-pull-9" style="border: 1px dotted #000000">
          
           
            
        
        </div>
         <div class="col-md-3 col-md-pull-9" style="border: 1px dotted #000000">
          
            <br />
         
            
        
        </div>

        <div class="col-md-12">
            <div class="col-md-3">
                 
                <a href="#" id="prLoadDrawing">
                    <div class="panel panel-default" id="divLoadDrawing">

                        <div class="panel-heading">
                            <div class="row">
                                <div class="col-xs-3">
                                    <i class="fa fa-mouse-pointer fa-5x"></i>
                                </div>
                                <div class="col-xs-9 text-right">
                                    <div class="huge">
                                        Download Drawing
                                    </div>
                                    <div>ไหลดไฟล์ Drawing!</div>
                                </div>
                            </div>
                        </div>


                    </div>
                </a>
               
                <a href="#" id="prLoadInsFile">
                    <div class="panel panel-info">

                        <div class="panel-heading">
                            <div class="row">
                                <div class="col-xs-3">
                                    <i class="fa fa-mouse-pointer fa-5x"></i>
                                </div>
                                <div class="col-xs-9 text-right">
                                    <div class="huge">
                                        Download Inspection
                                    </div>
                                    <div>ไหลดไฟล์ Inspection!</div>
                                </div>
                            </div>
                        </div>


                    </div>
                </a>

            </div>
            <div class="col-md-8">
                <br />
                <div style="color: #8b0707" id="rowsnum"></div>
                <div id="jsGrid"></div>
            </div>

             
        </div>

    </div>
</asp:Content>
