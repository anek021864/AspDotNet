<%@ Page Title="DataRegister" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="DataRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Display.DataRegister" %>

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
    <script src="../../Scripts/imgLiquid-min.js"></script>
    <script type="text/javascript" charset="utf-8">
        var CountNo = 0;
        function JSONToCSVConvertor(JSONData, ReportTitle, ShowLabel) {
            //If JSONData is not an object then JSON.parse will parse the JSON string in an Object
            var arrData = typeof JSONData != 'object' ? JSON.parse(JSONData) : JSONData;

            var CSV = '';
            //Set Report title in first row or line

            CSV += ReportTitle + '\r\n\n';

            //This condition will generate the Label/Header
            if (ShowLabel) {
                var row = "";

                //This loop will extract the label from 1st index of on array
                for (var index in arrData[0]) {
                    if (index == "__type") {
                        index = "";
                    }
                    //Now convert each value to string and comma-seprated
                    row += index + ',';
                }

                row = row.slice(0, -1);

                //append Label row with line break
                CSV += row + '\r\n';
            }

            //1st loop is to extract each row
            for (var i = 0; i < arrData.length; i++) {
                var row = "";

                //2nd loop will extract each column and convert it in string comma-seprated
                for (var index in arrData[i]) {
                    if (index == "ORDER_DATE") {
                        var mydate = new Date(parseInt(arrData[i][index].replace("/Date(", "").replace(")/", ""), 10));
                        if (moment(mydate).format() == "0001-01-01T07:00:00+07:00")
                            arrData[i][index] = '-'
                        arrData[i][index] = moment(mydate).format('DD-MM-YYYY HH:mm:ss');
                    }
                    else if (index == "__type") {
                        arrData[i][index] = "";
                    }
                    row += '"' + arrData[i][index] + '",';
                }

                row.slice(0, row.length - 1);

                //add a line break after each row
                CSV += row + '\r\n';
            }

            if (CSV == '') {
                alert("Invalid data");
                return;
            }

            //Generate a file name
            var fileName = "DataRegister";
            //this will remove the blank-spaces from the title and replace it with an underscore
            fileName += ReportTitle.replace(/ /g, "_");

            var blob = new Blob([CSV], { type: "text/csv;charset=utf-8;" });

            if (navigator.msSaveBlob) { // IE 10+
                navigator.msSaveBlob(blob, fileName + ".csv")
            } else {
                var link = document.createElement("a");
                if (link.download !== undefined) { // feature detection
                    // Browsers that support HTML5 download attribute
                    var url = URL.createObjectURL(blob);
                    link.setAttribute("href", url);
                    link.setAttribute("download", fileName + ".csv");
                    link.style = "visibility:hidden";
                    document.body.appendChild(link);
                    link.click();
                    document.body.removeChild(link);
                }
            }
        }
        function downloadDrawing(Path)
        {
            if (Path != "null") { 
                window.open(Path);

            }
            else {
                toastr.error("ยังไม่มี Drawing ครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function getDataRegisterJig() {
            var _data;
            $.ajax({
                type: "POST",
                url: "DataRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append("จำนวนทั้งหมด: "+_data.length+" รายการ");
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }
        $(document).ready(function () {
            $(".imgLiquid").imgLiquid({ fill: true });
            $('body').on('click', '#btnExport', function () {
                var result_json = JSON.stringify($("#jsGrid").jsGrid("option", "data")); 
                JSONToCSVConvertor(result_json, "Excel", true);

            });
            $('body').on('click', '#btnSearch', function () {
              //  var _data = getDataRegisterJig();

                $.ajax({
                    type: "POST",
                    url: "DataRegister.aspx/AjaxGetDataRegisterSuccess",
                    data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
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
                        $("#countAttachPicture").empty();
                        $("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                        $(function () {

                            var picture;
                            $("#jsGrid").jsGrid({
                                width: "100%",
                                inserting: false,
                                sorting: true,
                                paging: true,
                                pageSize: 10,
                                pageIndex: 1,
                                pageButtonCount: 5,
                                pagerContainer: null,
                                pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                                pagePrevText: "ก่อนหน้า",
                                pageNextText: "ถัดไป",
                                pageFirstText: "หน้าแรก",
                                pageLastText: "หน้าสุดท้าย",
                                pageNavigatorNextText: "&#8230;",
                                pageNavigatorPrevText: "&#8230;",
                                autoload: true,
                                controller: {
                                    loadData: function () {
                                        return _data;
                                    }
                                },



                                fields: [
                                    {
                                        width: 40, align: "center", title: "No", width: "3%", itemTemplate: function (value) {
                                            return CountNo++;
                                        }
                                    },
                                      {
                                          title: "Image", width: "25%", itemTemplate: function (value, item) {
                                              var image;
                                              var user = item;
                                              if (user.IMAGE != null) {
                                                  image = "../../content/FilePicture/" + user.IMAGE + "";
                                              }
                                              else {
                                                  image = "../../content/FilePicture/no_image.png";
                                              }



                                              return $("<img  class='card-img-top border border-success' src='" + image + " ' alt='Card image cap'  width='100%' height='180' stlye='position:relative'>").click(function (e) {
                                                  $("#imgBig").attr("src", image);
                                                  $("#modalPicture").modal();
                                                  e.stopPropagation();
                                              });
                                          }




                                      },
                                     {
                                         title: "Detail", itemTemplate: function (value, item) {
                                             var drawing;
                                             var user = item;
                                             if (user.DRAWING != null) {
                                                 drawing = "../../content/FileDrawing/" + user.DRAWING + "";
                                             }
                                             else {
                                                 drawing = null;
                                             }

                                             if (user.WC_CODE != sessionStorage.WC) {
                                                 drawing = "Access denied";
                                             }
                                             var result;

                                             var $div1 = $("<div style='width:100%''>");
                                             var $div2 = $("<div>")
                                                 .append("<div><span style='font-weight:bold'>Code&nbsp;:</span>&nbsp;" + user.JIG_CODE + "</div>")
                                                 .append("<div><span style='font-weight:bold'>Name&nbsp;:</span>&nbsp;" + user.JIG_NAME + "</div>")
                                    .append("<div><span style='font-weight:bold'>Rank&nbsp;:</span>&nbsp;" + user.JIGRANK + "</div>")
                                    .append("<div><span style='font-weight:bold'>Revision&nbsp;:</span>&nbsp;" + user.REV + "</div>")
                                                 .append("<div><span style='font-weight:bold'>Designer&nbsp;:</span>&nbsp;" + user.DESIGNBY + "</div>")
                                      .append("<div><span style='font-weight:bold;'>Status&nbsp;:</span>&nbsp;<span style='color: #8b0707'>" + user.STATUS + "</span></div>")
                                        .append("<div><span style='font-weight:bold'>WC&nbsp;:</span>&nbsp;" + user.WC + "/&nbsp;&nbsp;" + user.DEPT_ABB_NAME + "</div>")
                                                 .append("<div><a href='#' onclick = 'downloadDrawing(" + '"' + drawing + '"' + ")' style='font-weight:bold'>Drawing&nbsp;:&nbsp;<i class='fa fa-file'></i> " + user.DRAWING + "</a></div>")
                                              .append("<div><a href='#' onclick = 'Readmore(" + '"' + user.JIG_CODE + '"' + ")' style='font-weight:bold'>Read More ..&nbsp;&nbsp;<i ></i> " + "Click" + "</a></div>")


                                             return $("<tr>").append($("<td>").append($div1).append($div2));
                                         }




                                     },

                                      {
                                          title: "Root", itemTemplate: function (value, item) {
                                              var focus = 4;
                                              var user = item;
                                              var $div1 = $("<div style='width:100%'>3333");
                                              var $div2 = $("<div style='width:100%'>-->");

                                              if (user.STATUS == "Prepared") {
                                                  return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'>").addClass("")
                                                         .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                      .append("<tr>").append("<td>").append("<span style='color:#007acc'><i class='fa fa-user-plus'></i>" + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</span>")
                                             .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i> " + user.CHECKBY + "</span>")
                                             .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i></span>")
                                             .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i></span>")
                                             );
                                              }
                                              else if (user.STATUS == "Checked") {
                                                  return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'>").addClass("")
                                                         .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                      .append("<tr>").append("<td>").append("<h4 style='color:#007acc'><i class='fa fa-user-plus'></i>" + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</h4>")
                                               .append("<tr>").append("<td>").append("<span ><i class='fa fa-user-plus'></i>" + user.CHECKBY + "(" + user.DATECHECK + ")" + "</h4>")
                                               .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i> Manager</h4>")
                                               .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i></h4>")
                                               );
                                              }
                                              else if (user.STATUS == "Approved") {
                                                  return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large;' >").addClass("table").append("<tr>")
                                                           .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                           .append("<td>").append("<span  ><i class='fa fa-user-plus'></i>  " + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</span>")
                                                     .append("<tr>").append("<td>").append("<span   ><i class='fa fa-user-plus'></i>  " + user.CHECKBY + "(" + user.DATECHECK + ")" + "</span>")
                                                     .append("<tr>").append("<td>").append("<span   ><i class='fa fa-user-plus'></i>  " + user.APPROVEBY + "(" + user.DATEAPPROVE + ")" + "</span>")
                                                     .append("<tr>").append("<td>").append("<span   ><i class='fa fa-user-plus'></i>  (ATTACH SUCCESS)</span>")

                                                     );
                                              }
                                              else if (user.STATUS == "WaitAttach") {
                                                  return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'>").addClass("")
                                                         .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                      .append("<tr>").append("<td>").append("<span  ><i class='fa fa-user-plus'></i>" + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</span>")
                                                .append("<tr>").append("<td>").append("<span  ><i class='fa fa-user-plus'></i>" + user.CHECKBY + "(" + user.DATECHECK + ")" + "</span>")
                                                .append("<tr>").append("<td>").append("<span  ><i class='fa fa-user-plus'></i>" + user.APPROVEBY + "(" + user.DATEAPPROVE + ")" + "</span>")
                                                .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i>(WaitAttach Drawing)</span>")
                                                );
                                              }

                                              //   return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'><tr><td><i class='fa fa-user-plus'></i></td></tr><tr><td><i class='fa fa-user-plus'></i></td></tr><tr><td><i class='fa fa-user-plus'></i></td></tr></table>"));

                                          }




                                      },
                                ]
                            });
                        });
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
           


            });
            $("#jsGrid").jsGrid({


                //....................... Load Data ........................................
                onDataLoading: function (args)// before controller.loadData
                {

                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });

                },
                onDataLoaded: function (args) // on done of controller.loadData
                {
                    $("#modalMsgLoading").modal('toggle');

                },
                //......................................................................... 
                //..................... On Chang Page ......................................
                onRefreshing: function (args) {

                    CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                },
                //...........................................................................
            }); 
            $.ajax({
                type: "POST",
                url: "DataRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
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
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                    $(function () {

                        var picture;
                        $("#jsGrid").jsGrid({
                            width: "100%",
                            inserting: false,
                            sorting: true,
                            paging: true,
                            pageSize: 10,
                            pageIndex: 1,
                            pageButtonCount: 5,
                            pagerContainer: null,
                            pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                            pagePrevText: "ก่อนหน้า",
                            pageNextText: "ถัดไป",
                            pageFirstText: "หน้าแรก",
                            pageLastText: "หน้าสุดท้าย",
                            pageNavigatorNextText: "&#8230;",
                            pageNavigatorPrevText: "&#8230;",
                            autoload: true,
                            controller: {
                                loadData: function () {
                                    return _data;
                                }
                            },



                            fields: [
                                {
                                    width: 40, align: "center", title: "No", width: "3%", itemTemplate: function (value) {
                                        return CountNo++;
                                    }
                                },
                                  {
                                      title: "Image", width: "25%", itemTemplate: function (value, item) {
                                          var image;
                                          var user = item;
                                          if (user.IMAGE != null) {
                                              image = "../../content/FilePicture/" + user.IMAGE + "";
                                          }
                                          else {
                                              image = "../../content/FilePicture/no_image.png";
                                          }



                                          return $("<img  class='card-img-top border border-success' src='" + image + " ' alt='Card image cap'  width='100%' height='180' stlye='position:relative'>").click(function (e) {
                                              $("#imgBig").attr("src", image);
                                              $("#modalPicture").modal();
                                              e.stopPropagation();
                                          });
                                      }




                                  },
                                 {
                                     title: "Detail", itemTemplate: function (value, item) {
                                         var drawing;
                                         var user = item;
                                         if (user.DRAWING != null) {
                                             drawing = "../../content/FileDrawing/" + user.DRAWING + "";
                                         }
                                         else {
                                             drawing = null;
                                         }

                                         if (user.WC_CODE != sessionStorage.WC)
                                         {
                                             drawing = "Access denied";
                                         }
                                         var result;

                                         var $div1 = $("<div style='width:100%''>");
                                         var $div2 = $("<div>")
                                             .append("<div><span style='font-weight:bold'>Code&nbsp;:</span>&nbsp;" + user.JIG_CODE + "</div>")
                                             .append("<div><span style='font-weight:bold'>Name&nbsp;:</span>&nbsp;" + user.JIG_NAME + "</div>")
                                .append("<div><span style='font-weight:bold'>Rank&nbsp;:</span>&nbsp;" + user.JIGRANK + "</div>")
                                .append("<div><span style='font-weight:bold'>Revision&nbsp;:</span>&nbsp;" + user.REV + "</div>")
                                             .append("<div><span style='font-weight:bold'>Designer&nbsp;:</span>&nbsp;" + user.DESIGNBY + "</div>")
                                  .append("<div><span style='font-weight:bold;'>Status&nbsp;:</span>&nbsp;<span style='color: #8b0707'>" + user.STATUS + "</span></div>")
                                    .append("<div><span style='font-weight:bold'>WC&nbsp;:</span>&nbsp;" + user.WC + "/&nbsp;&nbsp;" + user.DEPT_ABB_NAME + "</div>")
                                             .append("<div><a href='#' onclick = 'downloadDrawing(" + '"' + drawing + '"' + ")' style='font-weight:bold'>Drawing&nbsp;:&nbsp;<i class='fa fa-file'></i> " + user.DRAWING + "</a></div>")
                                           .append("<div><a href='#' onclick = 'Readmore(" + '"' + user.JIG_CODE + '"' + ")' style='font-weight:bold'>Read More ..&nbsp;&nbsp;<i ></i> " + "Click" + "</a></div>")


                                         return $("<tr>").append($("<td>").append($div1).append($div2));
                                     }




                                 },

                                  {
                                      title: "Root", itemTemplate: function (value, item) {
                                          var focus = 4;
                                          var user = item;
                                          var $div1 = $("<div style='width:100%'>3333");
                                          var $div2 = $("<div style='width:100%'>-->");

                                          if (user.STATUS == "Prepared") {
                                              return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'>").addClass("")
                                                     .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                  .append("<tr>").append("<td>").append("<span style='color:#007acc'><i class='fa fa-user-plus'></i>" + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</span>")
                                         .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i> " + user.CHECKBY + "</span>")
                                         .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i></span>")
                                         .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i></span>")
                                         );
                                          }
                                          else if (user.STATUS == "Checked") {
                                              return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'>").addClass("")
                                                     .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                  .append("<tr>").append("<td>").append("<h4 style='color:#007acc'><i class='fa fa-user-plus'></i>" + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</h4>")
                                           .append("<tr>").append("<td>").append("<span ><i class='fa fa-user-plus'></i>" + user.CHECKBY + "(" + user.DATECHECK + ")" + "</h4>")
                                           .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i> Manager</h4>")
                                           .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i></h4>")
                                           );
                                          }
                                          else if (user.STATUS == "Approved") {
                                              return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large;' >").addClass("table").append("<tr>")
                                                       .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                       .append("<td>").append("<span  ><i class='fa fa-user-plus'></i>  " + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</span>")
                                                 .append("<tr>").append("<td>").append("<span   ><i class='fa fa-user-plus'></i>  " + user.CHECKBY + "(" + user.DATECHECK + ")" + "</span>")
                                                 .append("<tr>").append("<td>").append("<span   ><i class='fa fa-user-plus'></i>  " + user.APPROVEBY + "(" + user.DATEAPPROVE + ")" + "</span>")
                                                 .append("<tr>").append("<td>").append("<span   ><i class='fa fa-user-plus'></i>  (ATTACH SUCCESS)</span>")

                                                 );
                                          }
                                          else if (user.STATUS == "WaitAttach") {
                                              return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'>").addClass("")
                                                     .append("<tr>").append("<td>").append("<span  style='font-weight: bold' ><i class='fa fa-home'></i>  MAKING BY : " + user.WC + "(" + user.DEPT_ABB_NAME + ")</span><br\><br\>")
                                                  .append("<tr>").append("<td>").append("<span  ><i class='fa fa-user-plus'></i>" + user.PREPAREBY + "(" + user.DATEPREPARED + ")" + "</span>")
                                            .append("<tr>").append("<td>").append("<span  ><i class='fa fa-user-plus'></i>" + user.CHECKBY + "(" + user.DATECHECK + ")" + "</span>")
                                            .append("<tr>").append("<td>").append("<span  ><i class='fa fa-user-plus'></i>" + user.APPROVEBY + "(" + user.DATEAPPROVE + ")" + "</span>")
                                            .append("<tr>").append("<td>").append("<span><i class='fa fa-history'></i>(WaitAttach Drawing)</span>")
                                            );
                                          }

                                          //   return $("<tr>").append($("<td>").append("<table style='text-align: center;font-size:x-large'><tr><td><i class='fa fa-user-plus'></i></td></tr><tr><td><i class='fa fa-user-plus'></i></td></tr><tr><td><i class='fa fa-user-plus'></i></td></tr></table>"));

                                      }




                                  },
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
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : สืบค้นข้อมูลการลงทะเบียน Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center;">
                    <br />
                    <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50"   />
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
                </div>

                <div class="modal-body">
                    <div class="form-horizontal ">
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                            <div class="col-sm-10">
                                <input id="txtJigName" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                            <div class="col-sm-10">

                                <input id="txtJigCode" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Revision :</label>
                            <div class="col-sm-10">
                                <input id="txtRevision" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Rank :</label>
                                <div class="col-sm-10">
                                    <input id="txtRank" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">แนบไฟล์ :</label>
                                <div class="col-sm-10">
                                    <input id="filePicture" type="file" class="form-control" accept=".jpg, .jpeg" />
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnUpPicture" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>

    <div id="modalPicture" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body" style="text-align:center">

                    <img alt="" src="#"  id="imgBig" width="850" />
                </div>
                <div class="modal-footer">

                 

                </div>
            </div>
        </div>
    </div>




    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>
                     <option value="JIGRANK">Rank</option>
                        <option value="REV">Revision</option> 
                    <option value="WC_CODE">Marking By (WC)</option>
                    
                </select>
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-default" type="button" id="btnSearch">
                            <i class="fa fa-search"></i>Click
                        </button>
                          <button class="btn btn-success" type="button" id="btnExport">
                            <i class="fa fa-file"></i>&nbsp;&nbsp;Excel
                        </button>
                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div style="color: #8b0707" id="countAttachPicture"></div>
    <div id="jsGrid"></div>

   
</asp:Content>
