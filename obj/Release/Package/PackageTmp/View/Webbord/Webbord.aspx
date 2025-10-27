<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Webbord.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Webbord.Webbord" %>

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
    <link href="../../vendor/loading-bar/loading-bar.css" rel="stylesheet" />
    <script src="../../vendor/loading-bar/loading-bar.js"></script>
    <script>
        function Repley(TID) {
            $("#lbTID").empty();
            $("#lbTID").append(TID);

            $.ajax({
                type: "POST",
                url: "Webbord.aspx/AjaxGetDataTopic",
                data: '{TID: "' + TID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var iNum = 0;
                    var statusDay = "";
                    $.each(_data, function (i, item) {

                        var dnew = moment().format("YYYY-MM-DD");
                        var start = new Date(_data[i]["RECORDDATE"]),
        end = new Date(),
        diff = new Date(end - start),
        days = diff / 1000 / 60 / 60 / 24;
                        if (Math.round(days) > 365) {
                            days = Math.round(days) / 365;

                            statusDay = Math.round(days) + " ปีที่แล้ว";
                        }
                        else if (Math.round(days) == 0) {
                            statusDay = "วันนี้";
                        }
                        else {
                            statusDay = Math.round(days) + " วันที่แล้ว";
                        }

                        iNum = parseInt(i + 1);


                        $("#topic").empty();
                        $("#topic").append(_data[i]["TOPIC"]);
                        $("#Datetopic").empty();
                        $("#Datetopic").append(' ผุ้ตั้งกระทู้ ' + _data[i]["USERTOPIC"] + '  วันที่ตั้งกระทุ้ ' + _data[i]["RECORDDATE"] + ' เมื่อ ' + statusDay + '</div><br />');


                    });



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


            $.ajax({
                type: "POST",
                url: "Webbord.aspx/AjaxGetDataReplyCountView",
                data: '{TID: "' + TID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //c = 0;
                    //myTimer = setInterval(myCounter, 1000);
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    //$("#countProduct").html("");
                    //$("#countProduct").append("ใช้เวลาในการค้นหา " + c + " วินาที");
                    var result = "";

                    $("#Reply").empty();


                    var iNum = 0;
                    var statusDay = "";
                    $.each(_data, function (i, item) {
                        //var onePassRate = ((setZero(item.PASS)) / setZero(item.TOTAL)) * 100;
                        //result += "<tr>";
                        //result += "<td style='text-align:left'><a  style='cursor: pointer;'  onclick='bindDataProductionLog(" + '"' + produc_line + '"' + "," + '"' + item.CHEKER_NAME + '"' + "," + '"' + "0" + '"' + "   )' data-toggle='modal' >" + setZero(item.CHEKER_NAME) + "</a></td>";
                        //result += "<td style='text-align:center'>" + setZero(item.TOTAL) + "</td>";
                        //result += "<td style='text-align:center'>" + setZero(item.FAIL) + "</td>";
                        //result += "<td style='text-align:center'>" + setZero(item.PASS) + "</td>";
                        //result += "<td style='text-align:center'>" + setZero(onePassRate.toFixed(2)) + "</td>";

                        ////result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                        ////result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                        ////result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                        ////result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                        ////result += "<td>" + "" + "</td>";
                        ////result += "<td>" + " <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' onclick='inputdateJudment(" + '"' + table.rows.length + '"' + "   )' data-toggle='modal' ><i class='fa fa-history'></i>&nbsp;Judment Plan</button>" + "</td>";

                        //result += "</tr>";
                        var dnew = moment().format("YYYY-MM-DD");
                        var start = new Date(_data[i]["REPLYDATE"]),
        end = new Date(),
        diff = new Date(end - start),
        days = diff / 1000 / 60 / 60 / 24;
                        if (Math.round(days) > 365) {
                            days = Math.round(days) / 365;

                            statusDay = Math.round(days) + " ปีที่แล้ว";
                        }
                        else if (Math.round(days) == 0) {
                            statusDay = "วันนี้";
                        }
                        else {
                            statusDay = Math.round(days) + " วันที่แล้ว";
                        }

                        iNum = parseInt(i + 1);

                        $("#Reply").append('<div class="panel-body" style="font-size: 15px;"><p style="font-weight:bold"> ความคิดเห็นที่ ' + iNum + '</P> ' + _data[i]["ANSWER"] + '</div><div class="panel-footer"> ผุ้ตอบกระทู้ ' + _data[i]["REPLYNAME"] + '  วันที่ตั้งกระทุ้ ' + _data[i]["REPLYDATE"] + ' เมื่อ ' + statusDay + '</div><br />');


                    });
                    $("#tbbeforePassRate").append(result);

                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });




            $("#modalReply").modal();
        }

        function RepleyNoRefesh(TID) {
            $("#lbTID").empty();
            $("#lbTID").append(TID);

            $.ajax({
                type: "POST",
                url: "Webbord.aspx/AjaxGetDataTopic",
                data: '{TID: "' + TID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var iNum = 0;
                    var statusDay = "";
                    $.each(_data, function (i, item) {
                        var dnew = moment().format("YYYY-MM-DD");
                        var start = new Date(_data[i]["RECORDDATE"]),
        end = new Date(),
        diff = new Date(end - start),
        days = diff / 1000 / 60 / 60 / 24;
                        
                        if (Math.round(days) > 365) {
                            days = Math.round(days) / 365;

                            statusDay = Math.round(days) + " ปีที่แล้ว";
                        }
                        else if (Math.round(days) == 0) {
                            statusDay = "วันนี้";
                        }
                        else {
                            statusDay = Math.round(days) + " วันที่แล้ว";
                        }

                        iNum = parseInt(i + 1);


                        $("#topic").empty();
                        $("#topic").append(_data[i]["TOPIC"]);
                        $("#Datetopic").empty();
                        $("#Datetopic").append(' ผุ้ตั้งกระทู้ ' + _data[i]["USERTOPIC"] + '  วันที่ตั้งกระทุ้ ' + _data[i]["RECORDDATE"] + ' เมื่อ ' + statusDay + '</div><br />');


                    });



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


            $.ajax({
                type: "POST",
                url: "Webbord.aspx/AjaxGetDataReply",
                data: '{TID: "' + TID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    var result = "";

                    $("#Reply").empty();


                    var iNum = 0;
                    var statusDay = "";
                    $.each(_data, function (i, item) {

                        var dnew = moment().format("YYYY-MM-DD");
                        var start = new Date(_data[i]["REPLYDATE"]),
        end = new Date(),
        diff = new Date(end - start),
        days = diff / 1000 / 60 / 60 / 24;
                        if (Math.round(days) > 365) {
                            days = Math.round(days) / 365;

                            statusDay = Math.round(days) + " ปีที่แล้ว";
                        }
                        else if (Math.round(days) == 0) {
                            statusDay = "วันนี้";
                        }
                        else {
                            statusDay = Math.round(days) + " วันที่แล้ว";
                        }

                        iNum = parseInt(i + 1);

                        $("#Reply").append('<div class="panel-body" style="font-size: 15px;"><p style="font-weight:bold"> ความคิดเห็นที่ ' + iNum + '</P> ' + _data[i]["ANSWER"] + '</div><div class="panel-footer"> ผุ้ตอบกระทู้ ' + _data[i]["REPLYNAME"] + '  วันที่ตั้งกระทุ้ ' + _data[i]["REPLYDATE"] + ' เมื่อ ' + statusDay + '</div><br />');


                    });
                    $("#tbbeforePassRate").append(result);
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });




            $("#modalReply").modal();
        }


        function bindData(TIP) {
            $.ajax({
                type: "POST",
                url: "Webbord.aspx/AjaxGetDataTopic",
                data: '{TID: "' + TIP + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {

                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var table = $('#tbSending').DataTable({
                        responsive: true,
                        destroy: true,

                        "pageLength": 100,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2 '> <'col-sm-6'Bf>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{

                            text: '<i class="fa fa-bell"></i> ตั้งกระทู้ใหม่',
                            title: 'List_SoftwareControl',
                            action: function (e, dt, button, config) {

                                $("#modalTopic").modal();
                            }

                        },
                        {
                            extend: 'excelHtml5',
                            text: '<i class="fa fa-file-excel-o"></i> Excel',
                            title: 'TopicFile',

                        }],
                        data: _data,

                        columns: [
                               //{
                               //    "data": "id",
                               //    render: function (data, type, row, meta) {
                               //        return meta.row + meta.settings._iDisplayStart + 1;
                               //    }
                               //},
                                 //{ "data": "ORDER_ID" },
                         { "data": "TID" },
                       //  { "data": "TOPIC" },
                          {
                              "targets": 0,
                              "data": function (row, type, val, meta) {
                                  //  return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                  var dnew = moment().format("YYYY-MM-DD");
                                  var start = new Date(row.RECORDDATE),
                  end = new Date(),
                  diff = new Date(end - start),
                  days = diff / 1000 / 60 / 60 / 24;
                                  if (Math.round(days) < 7) {
                                      days = Math.round(days) / 365;

                                      statusDay = "NEW";
                                  } 
                                  else {
                                      statusDay = "Click";
                                  }
                                  return "<a style='cursor: pointer;' onclick='Repley(" + '"' + row.TID + '"' + ");'> " + row.TOPIC + "</a>" + "  <i class='fa fa-mouse-pointer'></i>" + statusDay;
                              }
                          },

                         { "data": "USERTOPIC" },
                         { "data": "RECORDDATE" },
                         { "data": "VIEWCOUNT" },
                         { "data": "REPLY" },

                         //{
                         //    "targets": 0,
                         //    "data": function (row, type, val, meta) {
                         //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                         //    }
                         //},
                        ],
                        order: [[0, "asc"]],
                    });
                    $('#tbSending thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                            }
                        });
                    });


                    $(':loading').loading('stop');
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function bindDataNoRefesh(TIP) {
            $.ajax({
                type: "POST",
                url: "Webbord.aspx/AjaxGetDataTopic",
                data: '{TID: "' + TIP + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {

                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var table = $('#tbSending').DataTable({
                        responsive: true,
                        destroy: true,

                        "pageLength": 100,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2 '> <'col-sm-6'Bf>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{

                            text: '<i class="fa fa-bell"></i> ตั้งกระทู้ใหม่',
                            title: 'List_SoftwareControl',
                            action: function (e, dt, button, config) {

                                $("#modalTopic").modal();
                            }

                        },
                        {
                            extend: 'excelHtml5',
                            text: '<i class="fa fa-file-excel-o"></i> Excel',
                            title: 'TopicFile',

                        }],
                        data: _data,

                        columns: [
                               //{
                               //    "data": "id",
                               //    render: function (data, type, row, meta) {
                               //        return meta.row + meta.settings._iDisplayStart + 1;
                               //    }
                               //},
                                 //{ "data": "ORDER_ID" },
                         { "data": "TID" },
                       //  { "data": "TOPIC" },
                          {
                              "targets": 0,
                              "data": function (row, type, val, meta) {
                                  //  return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";

                                  return "<a style='cursor: pointer;' onclick='Repley(" + '"' + row.TID + '"' + ");'> " + row.TOPIC + "</a>" + "  <i class='fa fa-mouse-pointer'></i>Click";
                              }
                          },

                         { "data": "USERTOPIC" },
                         { "data": "RECORDDATE" },
                         { "data": "VIEWCOUNT" },
                         { "data": "REPLY" },

                         //{
                         //    "targets": 0,
                         //    "data": function (row, type, val, meta) {
                         //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                         //    }
                         //},
                        ],
                        order: [[0, "asc"]],
                    });
                    $('#tbSending thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                            }
                        });
                    });


                    $(':loading').loading('stop');
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        $(document).ready(function () {
            bindData("");
            $.fn.modal.Constructor.prototype.enforceFocus = function () {
                modal_this = this
                $(document).on('focusin.modal', function (e) {
                    // Fix for CKEditor + Bootstrap IE issue with dropdowns on the toolbar
                    // Adding additional condition '$(e.target.parentNode).hasClass('cke_contents cke_reset')' to
                    // avoid setting focus back on the modal window.
                    if (modal_this.$element[0] !== e.target && !modal_this.$element.has(e.target).length
                        && $(e.target.parentNode).hasClass('cke_contents cke_reset')) {
                        modal_this.$element.focus()
                    }
                })
            };
            CKEDITOR.replace('TextArea1', {
                filebrowserBrowseUrl: '/ckfinder/ckfinder.html',
                filebrowserImageBrowseUrl: '/ckfinder/ckfinder.html?Type=Images',
                filebrowserFlashBrowseUrl: '/ckfinder/ckfinder.html?Type=Flash',
                filebrowserUploadUrl: '/ckfinder/core/connector/php/connector.php?command=QuickUpload&type=Files',
                filebrowserImageUploadUrl: '/ckfinder/core/connector/php/connector.php?command=QuickUpload&type=Images',
                filebrowserFlashUploadUrl: '/ckfinder/core/connector/php/connector.php?command=QuickUpload&type=Flash'
            });
            
            
            function CKupdate() {
                for (instance in CKEDITOR.instances)
                    CKEDITOR.instances[instance].updateElement();
            }


            $('body').on('click', '#btnComment', function () {

                if ($("#txtReplyName").val() != "") {

                    var CommentData = CKEDITOR.instances['TextArea1'].getData();

                    var tempData = {};
                    $.extend(tempData, {
                        TID: ($("#lbTID").html()),
                        ANSWER: (CommentData),
                        ReplyName: ($("#txtReplyName").val())
                    });

                    $.ajax({
                        type: "POST",
                        url: "Webbord.aspx/AjaxSetDataReply",
                        //data: '{TID: "' + $("#lbTID").html() + '",ANSWER: "' + CommentData + '",ReplyName: "' + $("#txtReplyName").val() + '"}',
                        data: "{StructureReply: " + JSON.stringify(tempData) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        beforeSend: function () {
                        },
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);







                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });



                    RepleyNoRefesh($("#lbTID").html());
                }
                else {
                    alert("กรุณาระบุนาม ด้วยครับ");
                    $("#txtReplyName").focus();
                }
            });

            $('body').on('click', '#btnTopic', function () {

                if ($("#txtTopicName").val() != "") {

                   

                    var tempData = {};
                    $.extend(tempData, {
                        TID: (""),
                        TOPIC: ($("#TextArea2").val()),
                        DESCRIPTION: ($("#TextArea2").val()),
                        USERTOPIC: ($("#txtTopicName").val()),
                        VIEWCOUNT: ("0")
                    });

                    $.ajax({
                        type: "POST",
                        url: "Webbord.aspx/AjaxSetDataTopic",
                        //data: '{TID: "' + $("#lbTID").html() + '",ANSWER: "' + CommentData + '",ReplyName: "' + $("#txtReplyName").val() + '"}',
                        data: "{StructureTopic: " + JSON.stringify(tempData) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        beforeSend: function () {
                        },
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);







                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });



                    bindDataNoRefesh("");
                    $("#modalTopic").modal('toggle');
                }
                else {
                    alert("กรุณาระบุนาม ด้วยครับ");
                    $("#txtTopicName").focus();
                }
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--<textarea name="detail" id="TextArea1" style="color:#2980b9"></textarea>--%>
    <div class="table-responsive">

        <table id="tbSending" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px; font-family: sans-serif">
            <thead>
                <tr>
                    <th style="width: 3%">ลำดับ</th>
                    <th style="width: 25%">ชื่อกระทู้</th>
                    <th style="width: 5%">ผุ้ตั้งกระทู้</th>
                    <th style="width: 5%">วันที่ตั้งกระทู้</th>
                    <th style="width: 5%">จำนวนอ่าน</th>
                    <th style="width: 5%">จำนวนตอบ</th>
                </tr>
                <tr id="tbl_headerSpare1">
                    <th>ลำดับ</th>
                    <th style="width: 20%">ชื่อกระทู้</th>
                    <th>ผุ้ตั้งกระทู้</th>
                    <th>วันที่ตั้งกระทู้</th>
                    <th>จำนวนอ่าน</th>
                    <th>จำนวนตอบ</th>

                </tr>
            </thead>
        </table>
    </div>

    <div id="modalReply" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 80%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body" style="font-family: sans-serif">
                    <div class="panel panel-primary">
                        <div class="panel-heading" style="font-size: 20px;"><i class="fa fa-question"></i>กระทู้ถาม</div>
                        <div class="panel-body" style="font-size: 15px;">
                            <label id="topic"></label>
                            <%--หากต้องการ Order Jig แล้ว Budget หมดต้องทำยังไง--%>
                        </div>
                        <div class="panel-footer">
                            <label id="Datetopic"></label>
                            <label id="TIP"></label>
                            <%--ผุ้ตั้งกระทู้ เอนก  วันที่ตั้งกระทุ้ 19 Sep 2019 เมื่อ 2 ชัวโมงที่แล้ว--%>
                        </div>


                    </div>
                </div>
                <div class="modal-body" style="font-family: sans-serif">
                    <div class="panel panel-default">
                        <div class="panel-heading" style="font-size: 20px;"><i class="fa fa-question"></i>ความคิดเห็น</div>

                        <div id="Reply">
                        </div>
                    </div>




                </div>
                <div class="modal-body" style="font-family: sans-serif">
                    <div class="panel panel-info">
                        <div class="panel-heading" style="font-size: 20px;">
                            <a class="btn btn-primary" id="btnComment"><i class="fa fa-comment"></i>แสดงความคิดเห็น</a>
                            <label id="lbTID"></label>
                        </div>
                        ตอบกระทุ้โดย :
                        <input type="text" id="txtReplyName" />
                        <textarea name="detail" id="TextArea1" style="color: #2980b9"></textarea>
                    </div>
                </div>
            </div>
        </div>
    </div>
     <div id="modalTopic" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 80%">
            <div class="modal-content">

                <div class="modal-body" style="font-family: sans-serif">
                    <div class="panel panel-info">
                        <div class="panel-heading" style="font-size: 20px;">
                            <a class="btn btn-primary" id="btnTopic"><i class="fa fa-bell"></i>ตั้งกระทู้ใหม่</a>
                             
                        </div>
                         ตั้งกระทุ้โดย :
                        <input type="text" id="txtTopicName" />
                        <br />
                          <br />
                         เขียนกระทู้ :
                          <br />

                        <textarea name="detail" id="TextArea2" class="form-control" rows="3" style="color: #2980b9"></textarea>
                    </div>
                </div>
                </div>
            </div>
         </div>
    
</asp:Content>
