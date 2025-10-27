<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="FixAssetTemp.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.FixAsset.FixAssetTemp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.2.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>

    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />


    <script src="../../vendor/Datables/DataTables-1.10.18/js/jquery.dataTables.min.js"></script>
    <script src="../bower_components/Datables/DataTables-1.10.18/js/dataTables.bootstrap.min.js"></script>
    <script src="../bower_components/bootstrap-toggle-master/js/bootstrap-toggle.min.js"></script>

    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>

    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.html5.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.print.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/dataTables.buttons.min.js"></script>
    <script src=".../../vendor/Datables/Buttons-1.5.2/js/buttons.flash.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/jszip.min.js"></script>
    <link href="../../vendor/Datables/DataTables-1.10.18/css/dataTables.bootstrap.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.jqueryui.min.css" rel="stylesheet" />
    <script>
        function Input(StockID) {

            $("#txtFixTemp").val("");
            $.ajax({
                type: "POST",
                url: "FixAssetOfficial.aspx/AjaxGetDataStock",
                data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + StockID + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                filtering: true,
                dataType: "json",
                pageSize: 10,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#txtStockID").val(_data[0]["STOCK_ID"]);
                    $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                    $("#txtJigName").val(_data[0]["JIG_NAME"]);
                    $(':loading').loading('stop');
                    $("#modalInput").modal();
                }
            });
           
        }
        function bindData() {

            $.ajax({
                type: "POST",
                url: "FixAssetOfficial.aspx/AjaxGetDataWaitInputFATemp",
                data: '{Column: "test",Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});

                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    //  $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#tbFixAssetOfficial').DataTable({
                        responsive: true,
                        "destroy": true,
                        "orderable": false,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                             {
                                 "data": "id",
                                 render: function (data, type, row, meta) {
                                     return meta.row + meta.settings._iDisplayStart + 1;
                                 }
                             },


                         { "data": "STOCK_ID" },
                         { "data": "PRNUMBER" },
                         { "data": "JIG_NAME" },
                         { "data": "JIG_CODE" },
                         { "data": "ACTUC_PRICE" },
                            { "data": "CURRENCY_ACTUAL" },
                            { "data": "DATEORDER" },
                            
                         {
                             "targets": 0,
                             "data": function (row, type, val, meta) {
                                 return "<button type='button' class='btn btn-primary btn-xs'  onclick='Input(" + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-plus'></i> Input</button>";
                             }
                         },
                        ],
                    });
                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });



        }

        $(document).ready(function () {
            // bindData();
            bindData();
            $('body').on('click', '#btnSave', function () {
                $.ajax({
                    type: "POST",
                    url: "FixAssetTemp.aspx/AjaxGetDataFixAssetTemp", 
                    data: '{Column: "FIXASSET_TEMP",Keyword: "' + $("#txtFixTemp").val() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                     

                        $('body ').loading({
                            theme: 'dark',
                            message: 'Please wait...',
                            start: true
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },

                    success: function (response) {
                        //  $("#modalMsgLoading").modal('toggle');
                        _data = response.d;
                        _data = $.parseJSON(_data);

                        if (_data.length > 0) {
                            alert(" มีหมายเลข Fix Asset Temp  นี้ในระบบแล้วครับ");
                        }
                        else {
                            $("#modalInput").modal('toggle');
                            $.ajax({
                                type: "POST",
                                url: "FixAssetTemp.aspx/AjaxSetDataFixAssetTemp",
                                data: '{StockID: "' + $("#txtStockID").val() + '",TempFix: "' + $("#txtFixTemp").val() + '"}',
                                contentType: "application/json; charset=utf-8",
                                sync: false,
                                filtering: true,
                                dataType: "json",
                                pageSize: 10,
                                beforeSend: function () {
                                    $('body ').loading({
                                        theme: 'dark',
                                        message: 'Please wait...',
                                        start: true
                                    });
                                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                                },
                                success: function (response) {
                                    var CountNo = 1;
                                    _data = response.d;
                                    // _data = $.parseJSON(_data);
                                    alert(_data);
                                    bindData();
                                    //$("#modalInput").modal();
                                }
                            });
                        }
                      
                        $(':loading').loading('stop');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(errorThrown);
                        $(':loading').loading('stop');
                    }
                });
                return false;
            });
            $("#txtSearch").on('keydown', function postinput() {

                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                    return false;
                }

                //  return false;
            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Input Fixasset Temp <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />

    <div class="form-group has-success" style="display:none">
        <label class="control-label" for="inputSuccess1">Input PR No. Or BarcodeID </label>
        <input type="text" class="form-control" id="txtSearch" />
        <span id="helpBlock2" class="help-block">After input then press "Enter key" </span>
    </div>

     <div class="panel panel-default">
            <div class="panel-heading" style="font-weight:bold">UPLOAD TEMP FIX ASSET [ ชื่อ sheet ต้องมีคำว่า Master ] <a  href="../../content/FileTemplete/Fomet Input Fix Asset Temp.xlsx"> --> Down load format click</a></div>
            <div class="panel-body">
              <div class="form-group">
            <label for="exampleInputFile">File input</label>

            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" Width="400px" />
            <p class="help-block">Please select file.</p>
        </div>

        <asp:Button ID="btnUploadFix" runat="server" Text="Upload" CssClass="btn-danger" OnClick="btnUploadFix_Click" />
        <asp:Button ID="Button2" runat="server" Text="Refresh" CssClass="btn-success" OnClick="Button2_Click" />
            </div>
        </div>

    <table id="tbFixAssetOfficial" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">

        <thead>
            <tr>
                <th style="width: 3%"></th>
                <th>BarcodeID<i class="fa fa-sort"></i></th>
                <th>PRNo<i class="fa fa-sort"></i></th>
                <th>Jig Name<i class="fa fa-sort"></i></th>
                <th>Jig Code</th>
                <th style="width: 10%">Actual Price</th>
                <th style="width: 10%">Actual Currency</th>
                  <th style="width: 10%">Date Order</th>
                <th style="width: 8%"></th>


            </tr>
            <tr id="tbl_headerSpare1">
                <th style="width: 3%"></th>
                <th>BarcodeID<i class="fa fa-sort"></i></th>
                <th>PRNo<i class="fa fa-sort"></i></th>
                <th>Jig Name<i class="fa fa-sort"></i></th>
                <th>Jig Code</th>
                <th style="width: 10%">Actual Price</th>
                <th style="width: 10%">Actual Currency</th>
                    <th style="width: 10%">Date Order</th>
                <th style="width: 8%"></th>

            </tr>

        </thead>


    </table>


    <div id="modalInput" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    Input Form 
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="form-group has-error">
                        <label class="control-label" for="inputWarning1">Barcode ID</label>
                        <input type="text" class="form-control" id="txtStockID" readonly="readonly">
                    </div>
                    <div class="form-group has-error">
                        <label class="control-label" for="inputWarning1">Jig Code</label>
                        <input type="text" class="form-control" id="txtJigCode" readonly="readonly">
                    </div>
                    <div class="form-group has-error">
                        <label class="control-label" for="inputWarning1">Jig Name</label>
                        <input type="text" class="form-control" id="txtJigName" readonly="readonly">
                    </div>
                    <div class="form-group has-error">
                        <label class="control-label" for="inputWarning1">Fix Asset Temp</label>
                        <input type="text" class="form-control" id="txtFixTemp">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancle</button>
                    <button type="button" id="btnSave" class="btn btn-primary">Save</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
