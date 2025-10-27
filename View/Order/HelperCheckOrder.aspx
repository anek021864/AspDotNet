<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="HelperCheckOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.HelperCheckOrder" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
       <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
     <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>
      <script src="../../Scripts/sweetalert.js"></script>
    <script type="text/javascript" charset="utf-8">
        var CountNo = 0;
        //function downloadFileEstCost() {

        //    var file = "../../content/FileEstCost/" + $("#FileEstCodt").val() + "";

        //    if ($("#FileEstCodt").val() != undefined) {
        //        window.open(file);

        //    }
        //    else {
        //        toastr.error("Not have design cost!!!", "ข้อความแจ้งเตือนจากระบบ", {
        //            "closeButton": false,
        //            "debug": false,
        //            "newestOnTop": false,
        //            "progressBar": true,
        //            "positionClass": "toast-top-left",
        //            "preventDuplicates": false,
        //            "onclick": null,
        //            "showDuration": "300",
        //            "hideDuration": "1000",
        //            "timeOut": "3000",
        //            "extendedTimeOut": "1000",
        //            "showEasing": "swing",
        //            "hideEasing": "linear",
        //            "showMethod": "fadeIn",
        //            "hideMethod": "fadeOut"

        //        });
        //    }
        //}
        //function LoadDrawing() {
        //    var Path = "../../content/FileDrawing/" + $("#spanLinkDownLoad").html() + "";
        //    window.open(Path);
        //}
        function ModalComment(OrderID) {
            $("#txtOrderID").empty();
            $("#txtOrderID").append(OrderID);
            $("#modalReject").modal();
        }
        function CheckOrder(ORDER_ID, Qty, JigCode, RevInStock, Type) {
            if ($('#terms').is(':checked')) {
                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/AjaxSetOrder",
                    data: '{OrderID: "' + ORDER_ID + '",Qty: "' + Qty + '",JigCode: "' + JigCode + '",RevInStock: "' + RevInStock + '",Type: "' + Type + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        if (_data == true) {
                            $("#modalDetailOrder").modal("toggle");
                            swal.fire({
                                title: "System notification message",
                                text: "Order checked successfully",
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
                                    window.location = "../../View/Order/CheckOrder.aspx";
                                }
                            });
                        }
                        else {
                            $("#modalReject").modal();
                            toastr.error("ไม่สามารถเช็คข้อมูลการ Order ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            }
            else {
                $('#terms').focus();
                $("#terms").removeAttr();
                $('#terms').wrap("<span></span>").parent().css({ border: "3px red solid" });
                toastr.error("กรุณากดยอมรับเงือนไข ก่อนอนุมติคำสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function detailOrder(OrderID) {
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDetailOrder",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    clearOrder();
                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#imgDetail").attr("src", image)
                        $("#detailOrderID").append(value.ORDER_ID);
                        $("#detailJigCode").append(value.JIG_CODE);
                        $("#detailJigName").append(value.JIG_NAME);
                        $("#detailRev").append(value.REV);
                        $("#detailModel").append(value.MODEL);
                        $("#detailBudget").append(value.BUDGET);
                        $("#detailPHASE").append(value.PHASE);
                        $("#detailType").append(value.TYPE);
                        $("#detailQty").append(value.QTY);
                        $("#detailClassifier").append(value.CLASSIFIER);
                        $("#detailPrice").append(value.PRICE);
                        $("#detailCurrency").append(value.CURRENCY);
                        $("#detailAmount").append(value.AMOUNT + "  K THB");
                        $("#detailDelDate").append(value.DELDATE);
                        $("#detailDebugDate").append(value.DEBUGDATE);
                        $("#detailSendingDate").append(value.SENDINGDATE);
                        $("#detailT").append(value.SUP_NAME2);
                        $("#detailT1").append(value.SUP_NAME3);
                        $("#detailT2").append(value.SUP_NAME4);
                        $("#detailSupplier").append(value.SUP_NAME1);
                        $("#detailReq").append(value.REQ);
                        $("#detailUse").append(value.USE);
                        $("#detailPay").append(value.PAY);
                        $("#detailSubledger").append(value.SUBLEDGER);
                        $("#detailCountry").append(value.COUNTRY);
                        $("#detailFixAsset").append(value.MODIFYFIX);
                        $("#detailRemark").append(value.REMARK);
                        $("#detailPiece").append(value.SUB_QTY);
                        $("#lbRequest").append(value.FIRST_NAME);
                        $("#lbDate").append(value.DATEORDER);
                        $("#spanLinkDownLoad").append(value.DRAWING);

                        $("#detailPartList").val(value.PARTLIST_MODIFY);

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            $("#modalDetailOrder").modal();
        }
        function clearOrder() {
            $("#spanLinkDownLoad").empty();
            $("#detailOrderID").empty();
            $("#detailJigCode").empty();
            $("#detailJigName").empty();
            $("#detailRev").empty();
            $("#centerID").empty();
            $("#detailModel").empty();
            $("#detailBudget").empty();
            $("#detailPHASE").empty();
            $("#detailType").empty();
            $("#detailQty").empty();
            $("#detailClassifier").empty();
            $("#detailPrice").empty();
            $("#detailCurrency").empty();

            $("#detailAmount").empty();
            $("#detailDelDate").empty();
            $("#detailDebugDate").empty();
            $("#detailSendingDate").empty();
            $("#detailT").empty();
            $("#detailT1").empty();
            $("#detailT2").empty();
            $("#detailSupplier").empty();
            $("#detailReq").empty();
            $("#detailUse").empty();
            $("#detailPay").empty();
            $("#detailSubledger").empty();
            $("#detailCountry").empty();
            $("#detailFixAsset").empty();
            $("#detailRemark").empty();
            $("#detailPartList").empty();
            $("#lbRequest").empty();
            $("#lbDate").empty();
            $("#lbChecked").empty();
            $("#lbDateChecked").empty();
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "HelperCheckOrder.aspx/AjaxGetDataWaitCheckOrder",
                data: '{Empno: "' + sessionStorage.Empno + '"}',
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
                    $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#countWaitCheckOrder").empty();
                    $("#countWaitCheckOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    if (_data.length > 0) {
                        $(function () {

                            $("#jsGrid").jsGrid({
                                width: "100%",
                                inserting: false,
                                sorting: true,
                                paging: true,
                                data: _data,
                                pageSize: 10,
                                pageButtonCount: 5,
                                pagerContainer: null,
                                pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                                pagePrevText: "ก่อนหน้า",
                                pageNextText: "ถัดไป",
                                pageFirstText: "หน้าแรก",
                                pageLastText: "หน้าสุดท้าย",
                                pageNavigatorNextText: "&#8230;",
                                pageNavigatorPrevText: "&#8230;",
                                fields: [
                                     {
                                         width: 40, align: "center", title: "No", itemTemplate: function (value) {
                                             return CountNo++;
                                         }
                                     },
                                    { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name" },
                                    { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code" },
                                   { name: "QTY", type: "text", width: "5%", title: "จำนวน" },
                                   { name: "FIRST_NAME", type: "text", width: "10%", title: "Order By" },

                                       {

                                           itemTemplate: function (value, item) {
                                               var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                               var $customButton = $(" <button type='button'  class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-check-square'></i>&nbsp;Checked</button>")
                                                   .text(item.Name)
                                                   .click(function (e) {
                                                       detailOrder(item.ORDER_ID);
                                                       e.stopPropagation();
                                                   });

                                               return $result.add($customButton);
                                           }
                                       }
                                ]
                            });
                        });
                    }
                    else {
                        //$.ajax({
                        //    type: "POST",
                        //    url: "WaitCheckRegister.aspx/AjaxGetDatPrapareRegister",
                        //    data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '"}',
                        //    contentType: "application/json; charset=utf-8",
                        //    dataType: "json",
                        //    sync: false,
                        //    beforeSend: function () {
                        //        $("#modalMsgLoading").modal({
                        //            backdrop: 'static',
                        //            keyboard: false
                        //        });
                        //        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                        //    },
                        //    success: function (response) {
                        //        var result;
                        //        $("#modalMsgLoading").modal('toggle');
                        //        _data = response.d;
                        //        _data = $.parseJSON(_data);

                        //        $(function () {

                        //            $("#jsGrid").jsGrid({
                        //                width: "100%",
                        //                inserting: false,
                        //                sorting: true,
                        //                paging: true,
                        //                data: _data,
                        //                pageSize: 10,
                        //                pageButtonCount: 5,
                        //                pagerContainer: null,
                        //                pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                        //                pagePrevText: "ก่อนหน้า",
                        //                pageNextText: "ถัดไป",
                        //                pageFirstText: "หน้าแรก",
                        //                pageLastText: "หน้าสุดท้าย",
                        //                pageNavigatorNextText: "&#8230;",
                        //                pageNavigatorPrevText: "&#8230;",
                        //                fields: [
                        //                     {
                        //                         width: 40, align: "center", title: "No", itemTemplate: function (value) {
                        //                             return CountNo++;
                        //                         }
                        //                     },
                        //                    { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name" },
                        //                    { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code" },
                        //                   { name: "REV", type: "text", width: "5%", title: "Rev." },
                        //                   { name: "JIGRANK", type: "text", width: "5%", title: "Rank" },
                        //                    {
                        //                        title: "Prepared", type: "text", width: "auto",
                        //                        itemTemplate: function (value, item) {
                        //                            var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                            var $customButton = $("<span>" + item.PREPARED + "(" + item.DATEPREPARED + ")" + "</span>")
                        //                                .text(item.Name)


                        //                            return $result.add($customButton);
                        //                        }
                        //                    },
                        //                     {
                        //                         title: "", type: "text", width: "auto",
                        //                         itemTemplate: function (value, item) {
                        //                             var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                        //                             var $customButton = $("<i class='fa fa-user'></i>Wait->&nbsp;" + item.CHECKBY + "</td>")
                        //                                 .text(item.Name)


                        //                             return $result.add($customButton);
                        //                         }
                        //                     },

                        //                ]
                        //            });
                        //        });

                        //    },
                        //    error: function (XMLHttpRequest, textStatus, errorThrown) {

                        //    }
                        //});
                    }

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        $(document).ready(function () {
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            bindData();
            $('body').on('click', '#btnComment', function () {
                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/AjaxGetRejectOrder",
                    data: '{OrderID: "' + $("#txtOrderID").html() + '",Comment: "' + $("#txtComment").html() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        $("#modalDetailOrder").modal("toggle");
                        swal.fire({
                            title: "System notification message",
                            text: "Order returned successfully",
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
                                window.location = "../../View/Order/CheckOrder.aspx";
                            }
                        });
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            });
            $('body').on('click', '#lbtnReject', function () {
                $("#modalDetailOrder").modal("toggle");
                ModalComment($("#detailOrderID").html());
            });
            $('body').on('click', '#lbtnOrder', function () {

                // Check Order New and Modify
                var type;
                if ($("#detailType").html() == "NEW" || $("#detailType").html() == "REP") {
                    type = "0";
                }
                else if ($("#detailType").html() == "MODIFY" || $("#detailType").html() == "INHOUSE") {
                    type = "1";
                }
                CheckOrder($("#detailOrderID").html(), $("#detailQty").html(), $("#detailJigCode").html(), $("#detailRev").html(), type);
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
                    <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                    <br />
                  

                </div>
            </div>

        </div>
    </div>
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : Check Order <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
     <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">

                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-default" type="button" id="btnSearch">
                            <i class="fa fa-search"></i>Click
                        </button>
                    </span>
                </div>
            </div>

        </div>
       
        <!-- /.col-lg-12 -->
    </div>
    <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabel">Comment:<span id="txtOrderID" /></h4>
                </div>

                <div class="modal-body">
                    <textarea id="txtComment" class="form-control" name="textarea" rows="5"></textarea>

                </div>
                <div class="modal-footer">
                   
                    <button type="button"  class="btn btn-default" data-dismiss="modal" >ยกเลิก</button>
                    <button type="button" id="btnComment" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>

     <div id="modalDetailOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                   <span class="alert-info" style="font-weight:bold"><i class="fa fa-download"></i> Check Drawing Click-->:<a href="#" id="spanLinkDownLoad" onclick="LoadDrawing();">QC5-000-0000.pdf</a></span>

                </div>

                <div class="modal-body">

                 

                    <table style="width: 100%">
                        <tr>
                            <td style="width: 30%;vertical-align: text-top">
                                <table>
                                    <tr style="background-color: #F0F8FF; border: 2px solid #000080; font-weight: bold; text-align: center">
                                        <td style="border: 2px solid #000080; width: 150px">Prepared by 
                                        </td>
                                        <td style="border: 2px solid #000080; width: 150px">Checked by J3/J4
                                        </td>
                                    </tr>
                                    <tr style="background-color: #F0F8FF; border: 2px solid #000080; text-align: center; height: 50px; vertical-align: middle">
                                        <td>
                                            <span id="lbRequest" "></span>
                                            
                                            <br /> 
                                                <span id="lbDate" "></span>
                                        </td>
                                        <td style="border: 2px solid #000080; width: 150px">
                                             <span id="lbChecked" "></span>
                                              <br /> 
                                             <span id="lbDateChecked" "></span>
                                           
                                        </td>
                                    </tr>
                                </table>
                                <div style="text-align: center; vertical-align: text-top">
                                    <div style="border: 2px solid #000000; height: 225px">
                                      
                                     <img alt="" src="#"  id="imgDetail" style="width:100%" height="220"  data-zoom-image="images/large/image1.jpg"   class="w3-border w3-round-medium"/>
                                        
                                         </div>

                                  <br />
                                    
                                      <a href="#" id ="lbtnOrder" Class="btn btn-danger" style="font-weight:bold" ><span class="fa fa-check-square"style="font-size:20px"></span><span  style="font-family: 'Angsana New'; font-weight: bold; font-size:30px">Checked </span></a>
                                   <a href="#" id ="lbtnReject" Class="btn btn-default" style="font-weight:bold" ><span class="fa fa-eject"style="font-size:20px"></span><span  style="font-family: 'Angsana New'; font-weight: bold; font-size:30px">Reject</span></a>

                                </div>
                                <br />
                                
                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px; vertical-align: text-top">

                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                         <b style="font-family: 'Angsana New';font-size: 20px">Subledger : </b>
                                      
                                          <span id="detailSubledger"  style="background-color:#f6f8b2"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                         <b style="font-family: 'Angsana New';font-size: 20px">Country : </b>
                                         <span id="detailCountry" style="background-color:#f6f8b2" ></span> 
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%;">
                                         <b style="font-family: 'Angsana New';font-size: 20px">Free : </b>
                                         <span id="detailFree" style="background-color:#f6f8b2"></span>      
                                       
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                         <b style="font-family: 'Angsana New';font-size: 20px">Modify Fixasset : </b> 
                                          <span id="detailFixAsset" style="background-color:#f6f8b2"></span> 
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%">
                                         <b style="font-family: 'Angsana New';font-size: 20px">Remark : </b> 
                                       <span id="detailRemark" style="background-color:#f6f8b2"></span> 
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">PartList : </b>

                                        <textarea id="detailPartList" cols="30" rows="10"  style="background-color:#f6f8b2" ></textarea>
                                        <%--<span id="detailPartList" ></span>--%>
                                    </div>
                                </div>
                                <br />
                              
                              


 
                                   
                            </td>
                            <td style="width: 70%;vertical-align: text-top">
                                <div style="margin-left: 40px">
                                      <div class="row">
                                        <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                        <div class="input-group">
                                            <input type="checkbox" id="terms" />
                                            <label for="terms">I accept the system requirements and confirm the Order </label>
                                        </div>
                                    </div>
                                    <br />
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>
                                      
                                        <span id="detailOrderID" style="background-color:#f6f8b2"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%">
                                        <b>Jig Code :</b>  
                                        
                                        <span id="detailJigCode" style="background-color:#f6f8b2"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%">
                                        <b>Jig Name :</b>
                                        <span id="detailJigName" style="background-color:#f6f8b2"></span>
                                        
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%">
                                        <b>Rev. : </b>
                                          <span id="detailRev" style="background-color:#f6f8b2"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Model : </b>
                                        <span id="detailModel" style="background-color:#f6f8b2"></span>
                                         
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%;">
                                        <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Budget : </b> 
                                          <span id="detailBudget" style="background-color:#f6f8b2"></span>  
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Phase : </b> 
                                        <span id="detailPHASE" style="background-color:#f6f8b2"></span>  
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Type : </b> 
                                          
                                            <span id="detailType" style="background-color:#f6f8b2"></span>  
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                      <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Qty : </b> 
                                     <span id="detailQty" style="background-color:#f6f8b2"></span>  
                                    </div>
                                     <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 50%">
                                      <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Piece Qty : </b> 
                                     <span id="detailPiece" style="background-color:#f6f8b2"></span>  
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                      <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Classifier : </b>  
                                        <span id="detailClassifier" style="background-color:#f6f8b2"></span>  
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                          <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span>Estimate Price : </b>
                                        <span id="detailPrice" style="background-color:#f6f8b2"></span>  
                                        <a href="#"   onclick="downloadFileEstCost();">Download file Click </a>
                                <input type="hidden" id="fileEstCost" />
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                       <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Currency : </b>
                                        
                                          <span id="detailCurrency" style="background-color:#f6f8b2"></span>   
                                        
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%">
                                       <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Amount : </b>  
                                          <span id="detailAmount" style="background-color:#f6f8b2"></span>  
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                         <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Delivery Date : </b>
                                       <span id="detailDelDate" style="background-color:#f6f8b2"></span>   
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Debug Date : </b>
                                        <span id="detailDebugDate" style="background-color:#f6f8b2"></span>    
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Sending Date : </b>
                                        <span id="detailSendingDate" style="background-color:#f6f8b2"></span>     
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px">Supplier Target  1: </b> 
                                       
                                         <span id="detailT" style="background-color:#f6f8b2"></span>     
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px">Supplier Target  2: </b>
                                       <span id="detailT1" style="background-color:#f6f8b2"></span>     
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px">Supplier Target  3: </b>
                                         <span id="detailT2" style="background-color:#f6f8b2"></span>     
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New';font-size: 20px">Vendor Actual : </b>
                                      
                                        <span id="detailSupplier" style="background-color:#f6f8b2"></span>  
                                       
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;  border-bottom-style: dashed; width: 95%">
                                      <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Request : </b>
                                         <span id="detailReq" style="background-color:#f6f8b2"></span>  
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%">
                                         <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Use : </b>
                                         
                                     <span id="detailUse" style="background-color:#f6f8b2"></span>  
                                      
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0;   border-bottom-style: dashed; width: 95%">
                                          <b style="font-family: 'Angsana New';font-size: 20px"><span style="color: #ff0000">*</span> Pay : </b>
                                         
                                          <span id="detailPay" style="background-color:#f6f8b2;"></span>  
                                    </div>


                                </div>


                            </td>
                        </tr>
                    </table>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
   

       <div style="color: #8b0707" id="countWaitCheckOrder"></div>
         <div id="jsGrid"></div>
    <asp:GridView ID="GridView1" runat="server"></asp:GridView>
</asp:Content>
