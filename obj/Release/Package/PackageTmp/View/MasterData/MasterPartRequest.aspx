<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterPartRequest.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterPartRequest" %>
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
        function detailPartRequest(issueNumber) {
            $.ajax({
                type: "POST",
                url: "MasterPartRequest.aspx/AjaxGetDataPartRequestCover",
                data: '{IssueNumber: "' + issueNumber + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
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
                    var checkboxes = document.querySelectorAll("input[type='checkbox']");

                    // Loop through all the checkboxes
                    for (var i = 0; i < checkboxes.length; i++) {
                        // Set the state of the checkbox
                        checkboxes[i].checked = false;
                    }

                    $("#txtPayWC").val(_data[0]["PAY_WC"]);
                    $("#txtProductGroup").val(_data[0]["PRODUCT_GROUP_NAME"]);
                    $("#txtProductType").val(_data[0]["TYPE_NAME"]);
                    $("#txtPurpose").val(_data[0]["PURPOSE"]);
                    $("#txtModel").val(_data[0]["MODEL"]);
                    $("#txtNeedDate").val(_data[0]["NEED_DATE"]);
                    $("#txtIssueNumber").val(_data[0]["ISSUE_NUMBER"]);

                    $("#txtCommentReject").val(_data[0]["REJECT_COMMENT"]);

                    //$("#checkboxSupplier").val(_data[0]["SUPP_ID"]);

                    var chkbox = false;
                    if (_data[0]["SUPP_ID"] == "True") {
                        chkbox = true;
                    }


                    $('#checkboxSupplier').prop('checked', chkbox);
                    $("#txtSumAmount").val(_data[0]["AMOUNT"]);
                    $("#txtSubledger").val(_data[0]["SUBLEDGER"]);
                    $("#lbPrepareBy").empty();
                    $("#lbPrepareBy").html(_data[0]["PREPARE_BY"] + "<br/>" + _data[0]["PREPARE_DATE"]);
                    $("#lbCheckBy").empty();
                    $("#lbCheckBy").html(_data[0]["CHECK_BY"] + "<br/>" + _data[0]["CHECK_DATE"]);
                    $("#lbApprove1By").empty();
                    $("#lbApprove1By").html(_data[0]["APPROVE1_BY"] + "<br/>" + _data[0]["APPROVE1_DATE"]);
                    $("#lbApprove2By").empty();
                    $("#lbApprove2By").html(_data[0]["APPROVE2_BY"] + "<br/>" + _data[0]["APPROVE2_DATE"]);
                    var str = _data[0]["DISTRIBUTION"];
                    var chkData = str.split(",");

                    for (i = 0; i < chkData.length; i++) {
                        //  var chkName = "#checkbox" + chkData[i];

                        $("#checkbox" + chkData[i]).prop('checked', true);
                    }

                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $("#modalMsgLoading").modal('toggle');
                }
            });


            $.ajax({
                type: "POST",
                url: "MasterPartRequest.aspx/AjaxGetDataListPartRequest",
                data: '{IssueNumber: "' + issueNumber + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#tbRequestPartList').DataTable({
                        responsive: true,
                        destroy: true,
                        "orderable": false,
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
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            { "data": "PART_NO" },
                            { "data": "PART_NAME" },
                            { "data": "DIM" },
                            { "data": "PROCESS" },
                            { "data": "QTY" },
                            { "data": "UNIT_PRICE" },
                            { "data": "AMOUNT" },



                        ],
                    });
                    $("#modalMsgLoading").modal('toggle');
                    $("#modalDetailRequestPart").modal();
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    // $("#modalMsgLoading").modal('toggle');
                }
            });


        }
        function bindDataPartRequest() {
            $.ajax({
                type: "POST",
                url: "MasterPartRequest.aspx/AjaxGetAllCoverDataPartRequest",
                //data: '{_Status: "' + "Prepare" + '",CheckBy: "' + sessionStorage.Empno + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (_data.length > 0) {
                        $("#lbCountPartRequest").empty();
                        $("#lbCountPartRequest").append(_data.length);
                        var table = $('#tbPartRequest').DataTable({
                            responsive: true,
                            destroy: true,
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
                                { "data": "PREPARE_DATE" },
                                { "data": "ISSUE_NUMBER" },
                                { "data": "PAY_WC" },
                                { "data": "PRODUCT_GROUP_NAME" },
                                //{ "data": "MODEL" },

                                //{ "data": "PART_NO" },
                                //{ "data": "PART_NAME" },
                                //{ "data": "QTY" },
                                //{ "data": "UNIT_PRICE" },
                                { "data": "AMOUNT" },
                                //{ "data": "NEED_DATE" },

                                { "data": "TYPE_NAME" },
                                //{ "data": "PURPOSE" },
                                { "data": "STATUS" },
                                { "data": "PREPARE_BY" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {


                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailPartRequest(" + '"' + row.ISSUE_NUMBER + '"' + ");'><i class='fa fa-check'></i> Click</button>";


                                    }
                                },
                            ],
                        });
                        $('#tbPartRequest thead tr:eq(0) th').each(function (i) {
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
                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "CheckOrder.aspx/AjaxGetWaitCheckCoverDataPartRequest",
                            data: '{_Status: "' + "Prepare" + '",CheckBy: "' + "" + '"}',
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            sync: false,
                            beforeSend: function () {
                                //$("#modalMsgLoading").modal({
                                //    backdrop: 'static',
                                //    keyboard: false
                                //});
                                //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                            },

                            success: function (response) {

                                _data = response.d;
                                _data = $.parseJSON(_data);


                                var table = $('#tbPartRequest').DataTable({
                                    responsive: true,
                                    destroy: true,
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
                                        { "data": "PREPARE_DATE" },
                                        { "data": "ISSUE_NUMBER" },
                                        { "data": "PAY_WC" },
                                        { "data": "PRODUCT_GROUP_NAME" },
                                        //{ "data": "MODEL" },

                                        //{ "data": "PART_NO" },
                                        //{ "data": "PART_NAME" },
                                        //{ "data": "QTY" },
                                        //{ "data": "UNIT_PRICE" },
                                        { "data": "AMOUNT" },
                                        //{ "data": "NEED_DATE" },

                                        { "data": "TYPE_NAME" },
                                        //{ "data": "PURPOSE" },
                                        { "data": "STATUS" },
                                        { "data": "PREPARE_BY" },
                                        {
                                            "targets": 0,
                                            "data": function (row, type, val, meta) {


                                                return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailPartRequest(" + '"' + row.ISSUE_NUMBER + '"' + ");'><i class='fa fa-check'></i> Click</button>";


                                            }
                                        },
                                    ],
                                });
                                $('#tbPartRequest thead tr:eq(0) th').each(function (i) {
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


                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(errorThrown);
                            }
                        });
                    }

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
        }

        $(document).ready(function () {
            bindDataPartRequest();


            $('body').on('click', '#btnCancel', function () {
                if (!confirm("Are you sure ?")) {
                    return false;
                }
                $.ajax({
                    type: "POST",
                    url: "MasterPartRequest.aspx/AjaxCancelPartRequest",
                    data: '{IssueNumber: "' + $("#txtIssueNumber").val() + '"}',
                    contentType: "application/json; charset=utf-8", 
                    async: false,
                    beforeSend: function () {
                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },

                    success: function (response) {
                        _data = response.d;
                        alert(_data);
                        $("#modalMsgLoading").modal('toggle');
                         
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(errorThrown);
                        $("#modalMsgLoading").modal('toggle');
                    }
                });
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row">
        <div class="col-md-12">
            <table id="tbPartRequest" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px; font-weight: 400">

                <thead>
                    <tr>
                        <th style="width: 3%"></th>
                        <th>Issue date</th>
                        <th>Issue number</th>
                        <th>PAY WC</th>
                        <th>Product group</th>
                        <%--<th>Model</th>
                        <th>Part No.</th>
                        <th>Part Name</th>
                        <th>Q'ty</th>
                        <th>Unit Price[THB]</th>--%>
                        <th>Amount</th>
                        <%--<th>Need date</th>--%>
                        <th>Product type</th>
                        <%--<th>Purpose</th>--%>
                        <th>Status</th>
                        <th>Request by</th>
                        <th style="width: 5%"></th>


                    </tr>
                    <tr>
                        <th style="width: 3%"></th>
                        <th>Issue date</th>
                        <th>Issue number</th>
                        <th>PAY WC</th>
                        <th>Product group</th>
                       <%-- <th>Model</th>
                        <th>Part No.</th>
                        <th>Part Name</th>
                        <th>Q'ty</th>
                        <th>Unit Price[THB]</th>--%>
                        <th>Amount</th>
                        <%--<th>Need date</th>--%>
                        <th>Product type</th>
                        <%--<th>Purpose</th>--%>
                        <th>Status</th>
                        <th>Request by</th>
                        <th style="width: 5%"></th>

                    </tr>


                </thead>


            </table>
        </div>
    </div>

    <div id="modalDetailRequestPart" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 98%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">

                    <div>
                        <div class="row" style="border: double 1px #808080; padding: 5px">
                            <div class="col-md-3">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-4 col-form-label">Issue Number :</label>
                                    <div class="col-sm-8">
                                        <input type="text" class="form-control" id="txtIssueNumber" readonly />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <textarea rows="5" id="txtCommentReject" class="form-control" placeholder="Reason for reject"></textarea>
                            </div>
                            <div class="col-md-6">
                                <table style="width: 100%; font-size: 13px; font-weight: bold; text-align: center" class="table table-bordered table-responsive">
                                    <tr>
                                        <th style="width: 25%">Approve2</th>
                                        <th style="width: 25%">Approve1</th>
                                        <th style="width: 25%">Check</th>
                                        <th style="width: 25%">Prepare</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbApprove2By">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                        <td>
                                            <label id="lbApprove1By">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                        <td>
                                            <label id="lbCheckBy">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                        <td>
                                            <label id="lbPrepareBy">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>

                        <div class="row" style="border: double 1px #808080; padding: 5px">

                            <div class="col-md-6">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Pay WC :</label>
                                    <div class="col-sm-3">
                                        <input type="text" class="form-control" id="txtPayWC" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Product Group :</label>
                                    <div class="col-sm-4">
                                        <input type="text" class="form-control" id="txtProductGroup" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Type :</label>
                                    <div class="col-sm-4">
                                        <input type="text" class="form-control" id="txtProductType" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Purpose :</label>
                                    <div class="col-sm-9">
                                        <textarea id="txtPurpose" rows="5" class="form-control" readonly></textarea>
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-6">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Supplier :</label>
                                    <div class="col-sm-1">
                                        <input type="checkbox" name="supplier" id="checkboxSupplier" class="checkbox checkbox-inline" />
                                    </div>
                                </div>

                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Model :</label>
                                    <div class="col-sm-5">
                                        <input type="text" class="form-control" id="txtModel" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Need date :</label>
                                    <div class="col-sm-5">
                                        <input id="txtNeedDate" type="text" class="form-control" readonly />
                                    </div>
                                </div>
                                     <div class="form-group row" style="text-align: left">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Cancel Part request :</label>
                                    <div class="col-sm-5">
                                      <button type="button" class="btn btn-danger btn-lg" id="btnCancel" data-dismiss="modal">Cancel Click</button>
                                    </div>
                                </div>
                            </div>


                        </div>

                        <div class="row" style="border: double 1px #808080; padding: 5px">

                            <%--  <div class="col-md-2">
                                 <div class="form-group row" style="text-align: right">

                                     <div class="col-sm-2">
                                         <button type="button" id="addRow" class="btn btn-primary"><i class="fa fa-plus-circle"></i>Add Part  </button>
                                     </div>
                                 </div>

                             </div>--%>
                            <div class="col-md-3">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Subledger :</label>
                                    <div class="col-sm-5">
                                        <input id="txtSubledger" readonly type="text" class="form-control" />
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-4">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Amount :</label>
                                    <div class="col-sm-5">
                                        <input id="txtSumAmount" readonly type="text" class="form-control" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12">




                                <table id="tbRequestPartList" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
                                    <thead>
                                        <tr>
                                            <th>Part No </th>
                                            <th>Part Name</th>
                                            <th>Dim</th>
                                            <th>Process</th>
                                            <th>Qty</th>
                                            <th>Unit Price[THB]</th>
                                            <th>Sum Price[THB]</th>

                                        </tr>

                                    </thead>


                                </table>
                            </div>

                        </div>
                        <div class="row" style="border: double 1px #808080; padding: 5px">
                            <div class="col-md-2">
                                <h4>Distribution</h4>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="PAD-HT" class="form-check-input" name="checkbox" id="checkboxPAD-HT">
                                    <label class="form-check-label" for="exampleCheck1">PAD-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PAD-RA" name="checkbox" class="form-check-input" id="checkboxPAD-RA">
                                    <label class="form-check-label" for="exampleCheck1">PAD-RA</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PC" name="checkbox" class="form-check-input" id="checkboxPC">
                                    <label class="form-check-label" for="exampleCheck1">PC</label>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="ICT-HT" class="form-check-input" name="checkbox" id="checkboxICT-HT">
                                    <label class="form-check-label" for="exampleCheck1">ICT-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="ICT-RA" class="form-check-input" name="checkbox" id="checkboxICT-RA">
                                    <label class="form-check-label" for="exampleCheck1">ICT-RA</label>
                                </div>

                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="LCD-HT" class="form-check-input" name="checkbox" id="checkboxLCD-HT">
                                    <label class="form-check-label" for="exampleCheck1">LCD-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="LCD-RA" class="form-check-input" name="checkbox" id="checkboxLCD-RA">
                                    <label class="form-check-label" for="exampleCheck1">LCD-RA</label>
                                </div>

                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="PUR1" class="form-check-input" name="checkbox" id="checkboxPUR1">
                                    <label class="form-check-label" for="exampleCheck1">PUR1</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PUR2" class="form-check-input" name="checkbox" id="checkboxPUR2">
                                    <label class="form-check-label" for="exampleCheck1">PUR2</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PUR3" class="form-check-input" name="checkbox" id="checkboxPUR3">
                                    <label class="form-check-label" for="exampleCheck1">PUR3</label>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="MO" class="form-check-input" name="checkbox" id="checkboxMO">
                                    <label class="form-check-label" for="exampleCheck1">MO</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="OTHER" class="form-check-input" name="checkbox" id="checkboxOTHER">
                                    <label class="form-check-label" for="exampleCheck1">OTHER</label>
                                </div>

                            </div>
                        </div>
                    </div>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">

            <div class="modal-content" style="text-align: center">
                <br />
                <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                <br />


            </div>
        </div>

    </div>
</asp:Content>

