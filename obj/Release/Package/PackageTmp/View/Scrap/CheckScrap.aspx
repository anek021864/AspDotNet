<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckScrap.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Scrap.CheckScrap" %>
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
     <style>
        body {
            font-family: "Segoe UI", 'sans-serif';
        }

        .avg {
            font-size: 77px;
            padding-top: 20px;
            color: #5CB85C;
        }

        .details {
            min-height: 355px;
            display: inline-block;
        }

        .rating {
            padding-left: 0px;
        }

        .skillLine {
            display: inline-block;
            width: 100%;
            padding: 3px 4px;
        }

        .skills {
            text-decoration: underline;
        }

        div.skill {
            background: #F58723;
            border-radius: 3px;
            color: white;
            font-weight: bold;
            padding: 3px 4px;
            width: 160px;
        }

        .skills1 {
            text-decoration: underline;
        }

        div.skill1 {
            background: #eee7e7;
            border-radius: 3px;
            color: black;
            font-weight: bold;
            padding: 3px 4px;
            width: auto;
        }
    </style>
    <script type="text/javascript" charset="utf-8">

        $(document).ready(function () {
            $.ajax({
                type: "POST",
                url: "DataScrap.aspx/AjaxGetDataScrap",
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
                    $("#modalMsgLoading").modal('toggle');
                    countWaitcheck = _data.length;
                    $("#countCheckStock").empty();
                    $("#countCheckStock").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                    //$(function () {

                    //    $("#jsGrid").jsGrid({
                    //        width: "100%",

                    //        sorting: true,
                    //        paging: true,
                    //        autoload: true,
                    //        controller: {
                    //            loadData: function () {
                    //                return _data;
                    //            }
                    //        },


                    //        pageSize: 50,
                    //        pageButtonCount: 5,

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
                    //                width: 40, align: "center", title: "No", css: "h6", itemTemplate: function (value) {
                    //                    return CountNo++;
                    //                }
                    //            },
                    //            { name: "STOCK_ID", type: "text", validate: "required", title: "ID", width: "15%", css: "h6", },
                    //            { name: "JIG_NAME", type: "text", validate: "required", width: "25%", title: "Jig Name", css: "h6" },
                    //            { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                    //            { name: "REV_INSTOCK", type: "text", width: "3%", title: "Rev.", css: "h6" },
                    //            { name: "JIGRANK", type: "text", width: "4%", title: "Rank", css: "h6" },
                    //            { name: "STATUS_STOCK", type: "text", title: "Status", width: "5%", css: "h6" },
                    //            { name: "STATUSLABEL", type: "text", title: "Label", width: "5%", css: "h6" },
                    //            { name: "WC_INSTOCK", type: "text", title: "WC", width: "5%", css: "h6" },
                    //            { name: "DEPT_ABB_NAME", type: "text", title: "Dep.", width: "10%", css: "h6" },
                    //            { name: "N_UPDATE_LOCAT", type: "text", title: "UpdateBy", width: "10%", css: "h6" },
                    //            { name: "DATE_USERINLINE", type: "text", title: "Date", width: "10%", css: "h6" },
                    //            {

                    //                css: "h6", width: "7%", itemTemplate: function (value, item) {
                    //                    var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                    //                    var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-primary btn-xs' data-toggle='modal' ><i class='fa fa-info'></i>&nbsp;เพิ่มเติม...</button>")
                    //                        .text(item.Name)
                    //                        .click(function (e) {

                    //                            if (item.IMAGE != null) {
                    //                                image = "../../content/FilePicture/" + item.IMAGE + "";
                    //                            }
                    //                            else {
                    //                                image = "../../content/FilePicture/no_image.png";
                    //                            }
                    //                            $("#imgJig").attr("src", image)

                    //                            $("#detailRank").empty();
                    //                            if (item.JIGRANK == "A") {
                    //                                $("#detailRank").css("color", "#8b0707").html(item.JIGRANK);
                    //                            }
                    //                            else if (item.JIGRANK == "B1") {
                    //                                $("#detailRank").css("color", "#5CB85C").html(item.JIGRANK);
                    //                            }
                    //                            else if (item.JIGRANK == "B2") {
                    //                                $("#detailRank").css("color", "#ffd800").html(item.JIGRANK);
                    //                            }
                    //                            else {
                    //                                $("#detailRank").css("color", "#808080").html(item.JIGRANK);
                    //                            }
                    //                            $("#detailJigCode").empty();
                    //                            $("#detailJigCode").html(item.JIG_CODE);

                    //                            $("#detailJigName").empty();
                    //                            $("#detailJigName").html(item.JIG_NAME);

                    //                            $("#detailDepControl").empty();
                    //                            $("#detailDepControl").html(item.WC_INSTOCK + "/" + item.DEPT_ABB_NAME);


                    //                            $("#detailLocation").empty();
                    //                            $("#detailLocation").html(item.MODEL_INSTOCK + "/" + item.CELL_INSTOCK);

                    //                            $("#detailOrderBy").empty();
                    //                            $("#detailOrderBy").html(item.USERORDER + " (" + item.DATEORDER + ")");

                    //                            $("#detailReceiveBy").empty();
                    //                            $("#detailReceiveBy").html(item.N_RECEIVE + "(" + item.DATE_RECEIVE + ")");

                    //                            $("#detailDebugBy").empty();
                    //                            $("#detailDebugBy").html(item.N_DEBUG + "(" + item.DATE_DEBUGING + ")");

                    //                            $("#detailSendingBy").empty();
                    //                            $("#detailSendingBy").html(item.N_SENDING + "(" + item.DATE_SENDING + ")");

                    //                            $("#detailUserReceive").empty();
                    //                            $("#detailUserReceive").html(item.N_USER_RECEIVE + "(" + item.DATE_USERRECEIVE + ")");

                    //                            $("#detailCtrl").empty();
                    //                            $("#detailCtrl").html(item.N_UPDATE_LOCAT + "(" + item.DATE_USERINLINE + ")");

                    //                            $("#modalReject").modal();
                    //                            e.stopPropagation();
                    //                        });

                    //                    return $result.add($customButton);
                    //                }
                    //            }

                    //        ]
                    //    });
                    //});




                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {

                    $.ajax({
                        type: "POST",
                        url: "DataScrap.aspx/AjaxGetDataScrap",
                        data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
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
                            $("#countCheckStock").empty();
                            $("#countCheckStock").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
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
                                        { name: "STOCK_ID", type: "text", validate: "required", title: "ID", width: "15%", css: "h6" },
                                        { name: "JIG_NAME", type: "text", validate: "required", width: "25%", title: "Jig Name", css: "h6" },
                                        { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                                        { name: "REV_INSTOCK", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                        { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "10%", css: "h6" },
                                         { name: "STATUSLABEL", type: "text", title: "Label", width: "10%", css: "h6" },
                                        { name: "WC_INSTOCK", type: "text", title: "WC", width: "5%", css: "h6" },
                                        { name: "DEPT_ABB_NAME", type: "text", title: "Dep.", width: "10%", css: "h6" },

                                        {

                                            css: "h6", itemTemplate: function (value, item) {
                                                var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                                var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' data-toggle='modal' ><i class='fa fa-info'></i>&nbsp;เพิ่มเติม...</button>")
                                                    .text(item.Name)
                                                    .click(function (e) {


                                                        if (item.IMAGE != null) {
                                                            image = "../../content/FilePicture/" + item.IMAGE + "";
                                                        }
                                                        else {
                                                            image = "../../content/FilePicture/no_image.png";
                                                        }
                                                        $("#imgJig").attr("src", image)

                                                        $("#detailRank").empty();
                                                        if (item.JIGRANK == "A") {
                                                            $("#detailRank").css("color", "#8b0707").html(item.JIGRANK);
                                                        }
                                                        else if (item.JIGRANK == "B1") {
                                                            $("#detailRank").css("color", "#5CB85C").html(item.JIGRANK);
                                                        }
                                                        else if (item.JIGRANK == "B2") {
                                                            $("#detailRank").css("color", "#ffd800").html(item.JIGRANK);
                                                        }
                                                        else {
                                                            $("#detailRank").css("color", "#808080").html(item.JIGRANK);
                                                        }

                                                        $("#detailID").empty();
                                                        $("#detailID").html(item.STOCK_ID);
                                                        $("#detailJigCode").empty();
                                                        $("#detailJigCode").html(item.JIG_CODE);

                                                        $("#detailJigName").empty();
                                                        $("#detailJigName").html(item.JIG_NAME);

                                                        $("#detailDepControl").empty();
                                                        $("#detailDepControl").html(item.WC_INSTOCK + "/" + item.DEPT_ABB_NAME);


                                                        $("#detailLocation").empty();
                                                        $("#detailLocation").html(item.MODEL_INSTOCK + "/" + item.CELL_INSTOCK);

                                                        $("#detailOrderBy").empty();
                                                        $("#detailOrderBy").html(item.USERORDER + " (" + item.DATEORDER + ")");

                                                        $("#detailReceiveBy").empty();
                                                        $("#detailReceiveBy").html(item.N_RECEIVE + "(" + item.DATE_RECEIVE + ")");

                                                        $("#detailDebugBy").empty();
                                                        $("#detailDebugBy").html(item.N_DEBUG + "(" + item.DATE_DEBUGING + ")");

                                                        $("#detailSendingBy").empty();
                                                        $("#detailSendingBy").html(item.N_SENDING + "(" + item.DATE_SENDING + ")");

                                                        $("#detailUserReceive").empty();
                                                        $("#detailUserReceive").html(item.N_USER_RECEIVE + "(" + item.DATE_USERRECEIVE + ")");

                                                        $("#detailCtrl").empty();
                                                        $("#detailCtrl").html(item.N_UPDATE_LOCAT + "(" + item.DATE_USERINLINE + ")");

                                                        $("#modalReject").modal();
                                                        e.stopPropagation();
                                                    });

                                                return $result.add($customButton);
                                            }
                                        }

                                    ]
                                });
                            });

                            $("#modalMsgLoading").modal('toggle');
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                }
            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : สืบค้นข้อมูลการทิ้ง Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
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
     <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="STOCK_ID">Barcode Scan</option>
                    <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>
                    <option value="MODEL_INSTOCK">Model</option>
                    <option value="JIGRANK">Rank</option>
                    <option value="WCCODE">Register By WC</option>
                     <option value="WC_INSTOCK">Laction WC</option>
                     <option value="DEPT_ABB_NAME">Location Dept</option>

                </select>
               
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
                      <asp:LinkButton CssClass="btn btn-success" ID="LinkButtonExcel" OnClick="LinkButtonExcel_Click" runat="server"><i class="fa fa-file"></i>&nbsp;&nbsp;Excel Click</asp:LinkButton>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    
   
         
    
    
    <div style="color: #8b0707" id="countCheckStock"></div>
    <div id="jsGrid"></div>
     <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
            <thead>
                <tr>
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
                </tr>
            </thead>
        </table>


    <asp:GridView ID="GridView1" runat="server"></asp:GridView>
     <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">

                    <div class="row">

                        <div class="well details">



                            <table style="width: 100%">
                                <tr>
                                    <td  style="text-align:left"> 
                                        <h2 style="text-decoration: underline;"><span id="detailID">QC54601A05-01</span> </h2>
                                          <img alt="" id="imgJig" class="card-img-top border border-success" src="../../content/FilePicture/BZ99_QC2_7987_2T_REV01.jpg" width="300" height="200"   />
                                    </td>
                                    <td> 
                                         <p class="text-left skills"><strong>Revision</strong></p>
                                            <span class="avg" id="detailRev">01</span>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 90%">
                                        <br />
                                        <p><strong>JigCode: </strong><span class="text-danger" id="detailJigCode">QC5-4601-A05 </span>
                                        <p><strong>JigName: </strong><span class="text-danger" id="detailJigName">E65 PF SEPARATION SHEET ASSY JIG</span> </p>
                                        <p><strong>Department Control: </strong><span class="text-danger" id="detailDepControl">N560/PDE-J RA </span></p>
                                          <p><strong>Loction: </strong><span class="text-danger" id="detailLocation">E65/C2-1 </span></p>
                                        <p class="text-left skills"><strong>Time Line</strong></p>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i> Order By</div>
                                               <div class="skill1 pull-left "><i  ></i>&nbsp;&nbsp;&nbsp;<span id="detailOrderBy">Anek Kansanthia (2018-03-21)</span> </div>
                                            
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i> Receive By</div>
                                           <div class="skill1 pull-left"><i  ></i>&nbsp;&nbsp;&nbsp;<span id="detailReceiveBy">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i> Debug By</div>
                                            <div class="skill1 pull-left"><i  ></i>&nbsp;&nbsp;&nbsp;<span id="detailDebugBy">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i> Sending By</div>
                                            <div class="skill1 pull-left"><i  ></i>&nbsp;&nbsp;&nbsp;<span id="detailSendingBy">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                         <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i> User Receive By</div>
                                            <div class="skill1 pull-left"><i  ></i>&nbsp;&nbsp;&nbsp;<span id="detailUserReceive">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i> Ctrl Location</div>
                                            <div class="skill1 pull-left"><i  ></i>&nbsp;&nbsp;&nbsp;<span id="detailCtrl">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>

                                    </td>
                                    <td style="vertical-align: top">
                                        <figure>
                                            <div id="qrcode"></div>
                                           
                                            <br />
                                            <p class="text-left skills"><strong>Rank</strong></p>
                                              <span class="avg" style="color:#8b0707" id="detailRank">A</span>
                                        </figure>
                                    </td>
                                </tr>
                            </table>
                        </div>

                    </div>

                </div>
            </div>

        </div>
    </div>
</asp:Content>