<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterCurrency.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.MasterCurrency" %>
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
                url: "MasterCurrency.aspx/AjaxGetDataCurrency",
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
                            width: "60%",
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
                                    width: 40, align: "center", title: "No", width: "5%", css: "h5", itemTemplate: function (value) {
                                        return CountNo++;
                                    }
                                },

                                { name: "CURRENCY", type: "text", validate: "required",  title: "Currency", css: "h5" },
                                { name: "EXCHANGE_RATE", type: "text",  title: "Excange Rate", css: "h5" },
                                { name: "UPDATEDATE", type: "text", title: "Date", css: "h5" },
                                {

                                    width:"10%",itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $("<button type='button'  id='btnRejectRegister' class='btn btn-info btn-sm ' data-toggle='modal'   ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                $("#txtCurrency").html("");
                                                $("#txtCurrency").html(item.CURRENCY);
                                                $("#txtExchenge").val(item.EXCHANGE_RATE); 
                                                $('#modalCurrency').modal();  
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

            $('body').on('click', '#btnSave', function () {
                $.ajax({
                    type: "POST",
                    url: "MasterCurrency.aspx/UpdateCurrency",
                    data: '{Currency: "' + $("#txtCurrency").html() + '",ExchangeRate: "' + $("#txtExchenge").val() + '"}',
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

                        if (_data == true)
                        {
                            $("#modalCurrency").modal('toggle');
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
                                    window.location = "../../View/PRIssue/MasterCurrency.aspx";
                                }
                            });
                           
                        }

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : Mangement Currencys <i class="glyphicon glyphicon-send"></i></div>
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
      <div id="modalCurrency" class="modal fade bd-example-modal-sm" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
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
                                <label for="inputEmail3" class="col-sm-2 control-label">สกุลเงิน :</label>
                                <div class="col-sm-10">
                                    <span id="txtCurrency"  class="label label-info la-bg"    style="width:100px"></span>

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">ค่าเงิน :</label>
                                <div class="col-sm-10">
                                    <input id="txtExchenge" type="text" class="form-control" placeholder="กรอก JigName"  style="width:100px;background-color:#f8eca1"/>

                                </div>
                            </div>

                            

                         

                        
                        </div>



                    </div>
                    <div class="modal-footer">
                        <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">ยกเลิก</button>
                        <button type="button" id="btnSave" class="btn btn-primary">บันทึก</button>
                    </div>
                </div>
            </div>

        </div>
    </div>
       <div style="color: #8b0707" id="rowsnum"></div>
            <div id="jsGrid" style="width:50%"></div>
</asp:Content>
