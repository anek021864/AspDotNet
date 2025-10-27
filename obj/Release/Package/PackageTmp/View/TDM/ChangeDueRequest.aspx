<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ChangeDueRequest.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.TDM.ChangeDueRequest" %>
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
    <script>
        function bindData(JobNumber) {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            var jsonData = JSON.stringify(JobNumber);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process6/GetDataForChangeDue", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json',
                },
                dataType: "json",
                sync: false,
                data: jsonData,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                    if (xhr.status != "200") {
                        alert(status);
                        alert("Can't read data job request.Please try again or loguot and login again.");
                        checkApi = false;
                    }

                    var table1 = $('#tbJobRequestList').DataTable({
                        responsive: true,
                        "orderable": false,
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'job-tdm-list',

                        }],
                        data: response,
                        columnDefs: [
                            {
                                targets: 0,
                                title: "No",
                                width: "5%",
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            {
                                targets: 1,
                                title: "Job Number",
                                width: "10%",
                                data: "jobNumber"
                            },
                            {
                                targets: 2,
                                title: "Part No",
                                width: "20%",
                                data: "partNo"
                            },
                            {
                                targets: 3,
                                title: "Part Name",
                                data: "partName"
                            },
                            //{
                            //    targets: 4,
                            //    title: "Status",
                            //    width: "10%",
                            //    "data": function (row, type, val, meta) {
                            //        return "Wait J4";
                            //    }
                            //},
                            {
                                targets: 4,
                                width: "7%",
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDetailJob(" + '"' + row.jobNumber + '"' + ");'><i class='fa fa-check'></i> Click</button>";
                                }
                            }
                        ],
                    });
                    $('#tbJobRequestList thead tr:eq(0) th').each(function (i) {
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

                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้

                    alert(error.responseText); 
                    $(':loading').loading('stop');
                }
            });
        }

        $(document).ready(function () {
            $('body').on('click', '#btnSearch', function () {
                if ($("#txtSearch").val() == "") {
                    $("#txtSearch").focus();
                    alert(" Please input JobNumber !");
                    return false;
                }
                bindData($("#txtSearch").val());
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Request Change Due<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="row">
        <div class="col-md-3">
            <input id="txtSearch" name="txtSearch" type="text" class="form-control form-control" placeholder="Input Job Number" />
        </div>
        <div class="col-md-2">
            <button id="btnSearch" type="button" class="btn btn-primary"><i class="fa fa-search"></i>Search</button>
        </div>
    </div>
    <div class="row">
        <div class="col-sm-12">
            <table id="tbJobRequestList" class="table table-striped table-bordered table-hover table-responsive" style="font-size: 12px">
                <%--  <tr>
                <th style="width: 5%">No</th>
                <th>Job number</th>
                <th>Part name</th>
                <th></th>
            </tr>
            <tr>
                <th style="width: 5%">No</th>
                <th>Job number</th>
                <th>Part name</th>
                <th></th>
            </tr>--%>
            </table>
        </div>
    </div>

    <div id="modalDetailJob" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 99%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                </div>
                <div class="modal-body">
                    <div style="border: solid; padding: 8px; margin: 5px">
                        <div class="row mb-1">
                            <div class="col-sm-12 fw-bold text-center" style="font-size: 20px">

                                <label>JIG TOOL AND EQUIPMENT REQUEST FORM TO TDM DIV.</label>
                            </div>
                            <div class="col-sm-12">
                                <label>1) Those who would like the job request must fill in the blanks inside of thick line  ผู้ยื่นขอให้ทำการผลิตงานกรุณาเขียนเนื้อหาในกรอบสีดำเข้ม</label>
                            </div>
                        </div>
                        <div class="row mb-1">
                            <div class="col-12">
                                <div class="col-md-4">
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Job request number :</label>
                                        <p id="pJobNumber" class="col-sm-7 ">N560/232016-2236</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Type ประเภทของงาน :</label>
                                        <p id="pTypeJob" class="col-sm-7 ">Part</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Classify จำแนกประเภท :</label>
                                        <p id="pClassify" class="col-sm-7 ">New mark</p>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-12 col-form-label">Cost chargt to ค่าใช้จ่าย</label>

                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">WC request :</label>
                                        <p id="pWCRequest" class="col-sm-7 ">N560</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Account code :</label>
                                        <p id="pAccountCode" class="col-sm-7 ">50174</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Subledger :</label>
                                        <p id="pSubledger" class="col-sm-7 ">001000</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Budgetcode :</label>
                                        <p id="pBudgetcode" class="col-sm-7 "></p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Charge WC :</label>
                                        <p id="pChargeWC" class="col-sm-7 ">N560</p>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-12 col-form-label">Delivery place สถานที่ส่งมอบ</label>

                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Place :</label>
                                        <p id="pPlace" class="col-sm-7 ">RA Factory phase 2</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Contact pers :</label>
                                        <p id="pContact" class="col-sm-7 ">Anek</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-5 col-form-label">Tel :</label>
                                        <p id="pTel" class="col-sm-7 ">13332</p>
                                    </div>

                                </div>

                            </div>

                        </div>
                        <div class="row mb-1">
                            <div class="col-12">
                                <div class="col-md-12">
                                    <table id="tbPartList" class="table table-striped table-bordered table-hover" style="font-size: 12px">


                                        <tr>
                                            <th>No.</th>
                                            <th style="width: 5%">Model</th>
                                            <th>Name</th>
                                            <th>Part No.</th>
                                            <th>Q'ty</th>
                                            <th>Unit</th>
                                            <th>Unit Price</th>
                                            <th>Amount</th>
                                            <th>3D Model</th>
                                            <th>Due date</th>


                                        </tr>
                                        <tr>
                                            <td>
                                                <label id="lbNo">1</label></td>
                                            <td>
                                                <label id="lbModel">F23</label></td>
                                            <td>
                                                <label id="lbPartName">FFC FOLDING AUTO JIG</label></td>
                                            <td>
                                                <label id="lbPartNo">BZ99-FFC-FLOD-1TR</label></td>
                                            <td>
                                                <label id="lbQty">2</label></td>
                                            <td>
                                                <label id="lbUnit">PCS</label></td>
                                            <td>
                                                <label id="lbUnitPrice">19510</label></td>
                                            <td>
                                                <label id="lbAmount">39020</label></td>
                                            <td>
                                                <label id="lb3DModel">Sup</label></td>
                                            <td>
                                                <label id="lbDueDate">05/05/2023</label></td>


                                        </tr>




                                    </table>
                                </div>
                                <div class="col-md-8">

                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-4 col-form-label">Memo/Attached document :</label>
                                        <p id="pMemo" class="col-sm-8 ">1 Set = 2 PCS</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-4 col-form-label">ประเภทสินค้า :</label>
                                        <p id="pCatProduct" class="col-sm-8 ">Part</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-4 col-form-label">รายละเอียดสินต้า :</label>
                                        <p id="pDetailProduct" class="col-sm-8 ">ชิ้นส่วนงานโลหะสำหรับรองรับการประกอบงาน</p>
                                    </div>
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-4 col-form-label">หน้าที่ของสินค้า :</label>
                                        <p id="pFunctionProduct" class="col-sm-8 ">ชิ้นส่วนนำมาประกอบ แก้ไข รองรับการประกอบงาน</p>
                                    </div>

                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-4 col-form-label">ขั้นตอนการใช้งาน :</label>
                                        <p id="pStepProduct" class="col-sm-8 ">นำชิ้นส่วนเปลี่ยนประกอบ แก้ไขเครื่องมือและนำไปใช้งาน</p>
                                    </div>
                                </div>

                                <div class="col-md-4">
                                    <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 14px">
                                        <tr>
                                            <th style="width: 25%">Prepare</th>
                                            <th style="width: 25%">Check</th>
                                            <th style="width: 25%">Approve</th>
                                            <th style="width: 25%">Approve2</th>
                                        </tr>
                                        <tr>
                                            <td>
                                                <label id="lbPrepare">
                                                    Kanokwan<br />
                                                    11-Sep-2024</label>
                                            </td>
                                            <td>
                                                <label id="lbCheck">
                                                    Anek<br />
                                                    12-Sep-2024</label></td>
                                            <td>
                                                <label id="lbApprove1">
                                                    Mana<br />
                                                    13-Sep-2024</label></td>
                                            <td>
                                                <label id="lbApprove2">
                                                    Abe<br />
                                                    13-Sep-2024</label></td>
                                        </tr>

                                    </table>
                                </div>

                            </div>

                        </div>
                    </div>
                    <div style="border: 1px solid; padding: 8px; margin: 5px">
                        <div class="row mb-1">
                            <div class="col-12">
                                <div class="col-md-12">
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-12 col-form-label">2) Ability and Capacity Evalution</label>

                                    </div>
                                </div>

                                <div class="col-md-12">
                                    <table class="table table-striped table-bordered table-hover" style="font-size: 12px">
                                        <tr>
                                            <th colspan="3">2.1 ) TDM ability judement</th>
                                            <th colspan="4">2.2 ) Capacity Evaluation IN-HOUSE : OUT SIDE  </th>
                                        </tr>
                                        <tr>
                                            <th style="width: 5px">No.</th>
                                            <th>Yes/No</th>
                                            <th>Remark</th>
                                            <th>Delivery Date</th>
                                            <th>Due on/over</th>
                                            <th>Remark</th>
                                        </tr>
                                        <tr>
                                            <td>
                                                <label>1</label></td>
                                            <td>
                                                <label id="lbJudmentResult">Yes</label>
                                            </td>
                                            <td>
                                                <labe id="lbRemarkJudment">-</labe>
                                            </td>
                                            <td>
                                                <label id="lbDeliveryDate">23-May-2023</label>
                                            </td>
                                            <td>
                                                <label id="lbDue">Over</label></td>
                                            <td>
                                                <label id="lbRemarkDue">lead time material</label></td>
                                        </tr>
                                    </table>

                                </div>
                            </div>
                        </div>

                        <div class="row mb-1">
                            <div class="col-12">
                                <div class="col-md-12">
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-12 col-form-label">3) Cost Evalution : Variable Cost + Process Cost ประเมินต้นทุนการผลิต</label>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                    <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px">
                                        <tr>
                                            <th colspan="2">TDM Dept.</th>
                                        </tr>
                                        <tr>
                                            <th style="width: 25%">Prepare</th>
                                            <th style="width: 25%">Mgr. Check</th>

                                        </tr>
                                        <tr>
                                            <td>
                                                <label id="lbP3Prepare">
                                                    Kanokwan<br />
                                                    11-Sep-2024</label>
                                            </td>
                                            <td>
                                                <label id="lbP3Check">
                                                    Anek<br />
                                                    12-Sep-2024</label></td>

                                        </tr>

                                    </table>

                                </div>
                                <div class="col-md-10">
                                    <table class="table table-striped table-bordered table-hover" style="font-size: 12px">
                                        <tr>
                                            <th colspan="7">3.1) TDM Estimate Cost for in-house CHT </th>
                                        </tr>
                                        <tr>
                                            <th>Target cost</th>
                                            <th>Variable cost</th>
                                            <th>Process cost</th>
                                            <th>Total cost</th>
                                            <th>vs Target</th>
                                            <th>Ratio</th>
                                            <th>Result</th>
                                        </tr>
                                        <tr>
                                            <td>
                                                <label id="lbTargetCost">39,020</label></td>
                                            <td>
                                                <label id="lbVariableCost">23,600</label>
                                            </td>
                                            <td>
                                                <label id="lbProcessCost">30,000</label>
                                            </td>
                                            <td>
                                                <label id="lbTotalCost">53,600</label>
                                            </td>
                                            <td>
                                                <label id="lbVsTarget">14,580</label></td>
                                            <td>
                                                <label id="lbRatio">137 %</label></td>
                                            <td>
                                                <label id="lbResult">Over target</label></td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <div class="row mb-1">
                            <div class="col-md-1">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-12 col-form-label">4) Approve by GM</label>
                                </div>
                                <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px">
                                    <tr>
                                        <th style="width: 25%">GM TDM</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbP4Approve">
                                                Kanokwan<br />
                                                11-Sep-2024</label>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                            <div class="col-md-7">
                                <div class="col-md-12">
                                    <label>5) Requester accept</label>
                                </div>
                                <div class="col-md-3">

                                    <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px">
                                        <tr>
                                            <th style="width: 50%">J3 Up</th>
                                            <th style="width: 50%">Manager</th>
                                        </tr>

                                        <tr>
                                            <td>
                                                <label id="lbP5J3Up">
                                                    Janya<br />
                                                    11-Sep-2024</label>
                                            </td>
                                            <td>
                                                <label id="lbP5Mgr">
                                                    Janya<br />
                                                    11-Sep-2024</label>
                                            </td>
                                        </tr>
                                    </table>
                                </div>
                                <div class="col-md-7 mb-3">
                                    <button id="btnAccept" type="button" class="btn btn-primary"><i class="fa fa-check-square"></i><b>Accept Job</b></button>
                                    <button id="btnCancel" type="button" class="btn btn-default "><i class="fa fa-stop-circle-o"></i><b>Cancel Job</b></button>
                                </div>
                                <br />
                                <div class="col-md-7">
                                    <textarea id="txtReason" rows="3" class="form-control" placeholder="Reason of the Job"></textarea>
                                </div>
                            </div>
                            <div class="col-md-5" style="display: none">
                                <label>6) PO Process TDM Job Order</label>
                                <table class="table table-sm table-bordered table-responsive-sm text-center">

                                    <tr>
                                        <th style="width: 25%">Order No.</th>
                                        <th style="width: 25%">Issue Date</th>

                                    </tr>

                                    <tr>
                                        <td>
                                            <input type="text" class="form-control form-control-sm" readonly />
                                        </td>
                                        <td>

                                            <input id="txtDelDate" name="txtDelDate" type="text" class="form-control form-control-sm" readonly>
                                        </td>

                                    </tr>

                                </table>
                            </div>

                        </div>
                    </div>
                    <div class="row mb-1">
                        <label class="col-sm-12 col-form-label">Approval story</label>
                        <div class="col-md-12">
                            <table id="tbApproval" style="font-size: 12px" class="table table-bordered table-striped">
                                <thead>
                                    <tr>
                                        <th style="width: 3%">#</th>
                                        <th>Name</th>
                                        <th>WC</th>
                                        <th>Date</th>
                                        <th>Status</th>
                                        <th>Remark</th>
                                    </tr>
                                </thead>

                            </table>
                        </div>

                    </div>



                </div>
            </div>
        </div>
    </div>
</asp:Content>
