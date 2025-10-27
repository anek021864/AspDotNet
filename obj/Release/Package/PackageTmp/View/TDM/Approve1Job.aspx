<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Approve1Job.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.TDM.Approve1Job" %>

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
        function setApproval(jobNumber) {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            var jsonData = JSON.stringify(jobNumber);

            $.ajax({
                url: URLAPI + "Login/GetApprovalJobRequest", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {

                    'Content-Type': 'application/json'
                },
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
                        alert(xhr.status);
                        alert("Can't read data job request.Please try again or loguot and login again.");
                        checkApi = false;

                    }

                    $("#lbPrepare").html(response[0].firstName + "<br/>" + response[0].dateApprove);
                    $("#lbCheck").html(response[1].firstName + "<br/>" + response[1].dateApprove);
                    $("#lbApprove1").html(response[2].firstName + "<br/>" + response[2].dateApprove);
                    $("#lbApprove2").html(response[3].firstName + "<br/>" + response[3].dateApprove);
                    $("#lbP3Prepare").html(response[4].firstName + "<br/>" + response[4].dateApprove);
                    $("#lbP3Check").html(response[5].firstName + "<br/>" + response[5].dateApprove);
                    $("#lbP4Approve").html(response[6].firstName + "<br/>" + response[6].dateApprove);
                    $("#lbP5J3Up").html(response[7].firstName + "<br/>" + response[7].dateApprove);
                    $("#lbP5Mrg").html(response[8].firstName + "<br/>" + response[8].dateApprove);
                    $("#lbP5GM").html(response[9].firstName + "<br/>" + response[9].dateApprove);
                    $("#lbP5FM").html(response[10].firstName + "<br/>" + response[10].dateApprove);
                    $("#lbP5VIP").html(response[11].firstName + "<br/>" + response[11].dateApprove);

                    var table1 = $('#tbApproval').DataTable({
                        responsive: true,
                        destroy: true,
                        dom: 't',
                        pageLength: -1,
                        "orderable": false,
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'job-tdm-list',

                        }],
                        data: response,

                        columnDefs: [
                            {
                                targets: 0,
                                width: "5%",
                                data: function (row, type, val, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            {
                                targets: 1,
                                width: "25%",
                                data: function (row, type, val, meta) {
                                    if (row.name != "-") {
                                        return row.name;
                                    }
                                    else {
                                        return "-";
                                    }
                                }
                            },
                            {
                                targets: 2,
                                width: "10%",
                                data: function (row, type, val, meta) {
                                    return row.wc;
                                }
                            },
                            {
                                targets: 3,

                                data: function (row, type, val, meta) {
                                    return row.dateApprove;
                                }
                            },
                            {
                                targets: 4,
                                width: "30%",
                                data: function (row, type, val, meta) {
                                    return row.status;
                                }
                            },
                            {
                                targets: 5,

                                data: function (row, type, val, meta) {
                                    return row.remark;
                                }
                            },


                        ]

                    });
                    $(':loading').loading('stop');

                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }
                    checkApi = false;
                    $(':loading').loading('stop');
                }
            });
        }
        function setData(response) {
            $("#pJobNumber").text(response.jobNumber);
            $("#pTypeJob").text(response.jobType);
            $("#pClassify").text(response.classify);
            $("#pWCRequest").text(response.wcrequest);
            $("#pAccountCode").text(response.accountCode);
            $("#pSubledger").text(response.subledger);
            $("#lbBudgetcode").text(response.budgetCode);
            $("#lbChargeWC").text(response.chargeWc);
            $("#pPlace").text(response.place);
            $("#pContact").text(response.contactPers);
            $("#pTel").text(response.tel);
            $("#hiddenOrderId").val(response.orderId);

            $("#lbModel").text(response.model);
            $("#lbPartName").text(response.partName);
            $("#lbPartNo").text(response.partNo);
            $("#lbQty").text(response.qty);
            $("#lbUnit").text(response.unit);
            $("#lbUnitPrice").text(formatCurrency(response.unitPrice));
            $("#lbAmount").text(formatCurrency(response.amount));
            if (response.model3D == "true") {
                $("#lb3DModel").text("Have");
            }
            else {
                $("#lb3DModel").text("Not have");
            }
            $("#lbDueDate").text(formatDate(response.estDueDate));

            $("#pMemo").text(response.memo);
            $("#pCatProduct").text(response.productType);
            $("#pDetailProduct").text(response.productDetail);
            $("#pFunctionProduct").text(response.productFunction);
            $("#pStepProduct").text(response.productFunctionStep);

            //$("#lbJudmentResult").text(response.abilityAdjustment);
            $("#lbRemarkJudment").text(response.abilityAdjustmentRemark);
            $("#lbDeliveryDate").text(formatDate(response.deliveryDate));
            //$("#lbDue").text(response.deliveryDate);
            $("#lbRemarkDue").text(response.deliveryDateRemark);


            $("#lbTargetCost").text(formatCurrency(response.targetCost));
            $("#lbVariableCost").text(formatCurrency(response.variableCost));
            $("#lbProcessCost").text(formatCurrency(response.processCost));
            $("#lbTotalCost").text(formatCurrency(response.totalCost));
            $("#lbVsTarget").text(formatCurrency(response.vstarget));
            $("#lbRatio").text(response.ratio);
            $("#txtReason").text(response.requesterAcceptReason);


            if (response.abilityAdjustment == "0") {
                $("#lbJudmentResult").text("Yes");
            }
            else {
                $("#lbJudmentResult").text("No");
            }

            if (response.dueOn == "0") {
                $("#lbDue").text("On due");
            }
            else {
                $("#lbDue").text("Over due");
            }

            if (response.result == "0") {
                $("#lbResult").text("Over target");
            }
            else {
                $("#lbResult").text("On target");
            }

            $("#modalDetailJob").modal();
        }
        function setDetailJob(jobNumber) {
            var checkApi = true;

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            getCookie('token');
            checkToken(URLAPI);
            var jsonData = JSON.stringify(jobNumber);
            $.ajax({
                url: URLAPI + "Process3/GetJobRequestByNumber", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
                },
                async: false,
                data: jsonData,
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้


                    if (xhr.status != "200") {
                        alert(xhr.status);
                        alert("Can't read data job request.Please try again or loguot and login again.");
                        checkApi = false;

                    }
                    setData(response);
                    setApproval(jobNumber);


                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }
                    checkApi = false;
                    //return false;
                }
            });
        }
        function setDetailJob(jobNumber) {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            getCookie('token');
            checkToken(URLAPI);
            var jsonData = JSON.stringify(jobNumber);
            $.ajax({
                url: URLAPI + "Process3/GetJobRequestByNumber", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
                },
                async: false,
                data: jsonData,
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้


                    if (xhr.status != "200") {
                        alert(xhr.status);
                        alert("Can't read data job request.Please try again or loguot and login again.");
                        checkApi = false;

                    }
                    setData(response);
                    setApproval(jobNumber);


                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }
                    checkApi = false;
                    //return false;
                }
            });
        }
        function bindData() {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            var jsonData = JSON.stringify("8");
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process3/GetJobRequest", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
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
                            {
                                targets: 4,
                                title: "Requested By",
                                data: "requestedBy"
                            },

                            {
                                targets: 5,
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

                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''

                    }
                    if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''

                    }
                    if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }
                    checkApi = false;
                    $(':loading').loading('stop');
                }
            });
        }
        function call_api_process3_accept_job(jobNumber) {
            var multiData = {};

            multiData = {
                "approval": {
                    "jobNumber": jobNumber,
                    "userId": sessionStorage.Empno,
                    "statusId": "9",
                    "approveDate": moment().format('D/M/YYYY'),
                    "remark": ""
                },
                "jobRequest": {
                    "jobNumber": jobNumber,
                    "orderID": "string",
                    "currentStatusID": "9",
                    "requesterAcceptReason": $("#txtReason").val()
                }
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            var jsonData = JSON.stringify(multiData);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process3/RequesterApproveJob", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
                },
                // async: false,
                data: jsonData,
                beforeSend: function () {
                    $('#modalDetailJob').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้


                    $(':loading').loading('stop');
                    if (xhr.status == "200") {
                        alert("Accept job success ");
                        window.location = "../../View/TDM/Approve1Job.aspx";
                    }
                    else {
                        alert(xhr.statusText);
                    }
                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }

                }
            });

        }
        function call_api_process3_cancel_job(jobNumber) {
            var multiData = {};

            multiData = {
                "approval": {
                    "jobNumber": jobNumber,
                    "userId": sessionStorage.Empno,
                    "statusId": "104",
                    "approveDate": moment().format('D/M/YYYY'),
                    "remark": $("#txtReason").val()
                },
                "jobRequest": {
                    "jobNumber": jobNumber,
                    "orderID": "string",
                    "currentStatusID": "104",
                    "requesterAcceptReason": $("#txtReason").val()
                }
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            var jsonData = JSON.stringify(multiData);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process3/RequesterApproveJob", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
                },
                async: false,
                data: jsonData,

                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                    if (xhr.status == "200") {
                        alert(xhr.statusText);
                        $("#modalDetailJob").modal('toggle');
                        window.location = "../../View/TDM/Approve1Job.aspx";
                    }
                    else {
                        alert(xhr.statusText);
                    }
                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }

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
            $('body').on('click', '#btnAccept', function () {

                if (sessionStorage.BrandID != "M1" && sessionStorage.BrandID != "M2" && sessionStorage.BrandID != "HP1") {
                    alert("You are not authorized.!");
                    return false;
                }
                if (!confirm("Are you sure accept ?")) {
                    return false;
                }
                call_api_process3_accept_job($("#pJobNumber").text());
            });

            $('body').on('click', '#btnCancel', function () {
                if (sessionStorage.BrandID != "M1" && sessionStorage.BrandID != "M2" && sessionStorage.BrandID != "HP1") {
                    alert("You are not authorized.!");
                    return false;
                }
                if ($("#txtReason").val() == "") {
                    alert("Please input reason for cancel !!!");
                    $("#txtReason").focus();
                    return false;
                }
                if (!confirm("Are you sure cancel ?")) {
                    return false;
                }
                call_api_process3_cancel_job($("#pJobNumber").text());

            });

            $('body').on('click', '#btnDownloadDrawing', function () {

                if ($("#pClassify").html() == "INHOUSE_MODIFY" || $("#pClassify").html() == "INHOUSE_REPAIR") {
                    downloadDrawingMR($("#hiddenOrderId").val());
                }
                else {
                    DownloadDrawing($("#lbPartNo").html());
                }
            });

            $('body').on('click', '#btnDownloadInspectionStandard', function () {
                if ($("#pClassify").html() == "INHOUSE_MODIFY" || $("#pClassify").html() == "INHOUSE_REPAIR") {
                    downloadInspectionMR($("#hiddenOrderId").val());
                }
                else {
                    DownloadInspection($("#lbPartNo").html());
                }
            });
            $('body').on('click', '#btnDownloadEstimateCost', function () {
                if ($("#pClassify").html() == "INHOUSE_MODIFY" || $("#pClassify").html() == "INHOUSE_REPAIR") {
                    downloadEstimateCostMR($("#hiddenOrderId").val());
                }
                else {
                    DownloadEstimateCost($("#lbPartNo").html());
                }
            });

        });
    </script>
    <style>
        /*p {*/
        /*text-decoration: underline;*/
        /*width: 100%;
            background-color: #f9f9f9;
        }

        .mb-button {
            margin-bottom: 2rem;
        }

        .row.mb-1 {
            border-bottom: solid;
            border-width: 1px;
            border-color: #dcdada;
            margin-bottom: 1rem;
            padding-top: 1rem;
        }*/
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Accept job TMD by M1 <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />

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
                                 <input type="hidden" id="hiddenOrderId" />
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
        <p id="lbBudgetcode" class="col-sm-7">-</p>
    </div>
    <div class="form-group-sm row mb-0">
        <label class="col-sm-5 col-form-label">Charge WC :</label>
        <p id="lbChargeWC" class="col-sm-7 ">-</p>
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
                                <div class="col-md-8">
                                    <table>
                                        <tr>
                                            <td>
                                                <label>Drawing :</label></td>
                                            <td>&nbsp;
                <button type="button" id="btnDownloadDrawing" class="btn btn-default"><i class="fa fa-file">&nbsp;Download</i></button></td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <label>Inspection Standard :</label></td>
                                            <td>&nbsp;
                <button type="button" id="btnDownloadInspectionStandard" class="btn btn-default"><i class="fa fa-file">&nbsp;Download</i></button></td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <label>Estimat Cost :</label></td>
                                            <td>&nbsp;
                <button type="button" id="btnDownloadEstimateCost" class="btn btn-default"><i class="fa fa-file">&nbsp;Download</i></button></td>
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
                            <div class="col-md-2">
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
                            <div class="col-md-3">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-12 col-form-label">5) Requester accept</label>
                                </div>

                                <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px">
                                    <tr>
                                        <th style="width: 50%">J3 Up</th>
                                        <th style="width: 50%">Manager</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbP5J3Up">
                                                -<br />
                                                -</label>
                                        </td>
                                        <td>
                                            <%--  <label id="lbP5Mgr">
                                                Janya<br />
                                                11-Sep-2024</label>--%>
                                            <button id="btnAccept" type="button" class="btn btn-primary"><i class="fa fa-check-square"></i><b>Accept</b></button>
                                            <button id="btnCancel" type="button" class="btn btn-default "><i class="fa fa-stop-circle-o"></i><b>Cancel</b></button>


                                        </td>
                                    </tr>
                                </table>



                            </div>
                            <div class="col-md-3">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-12 col-form-label">.</label>
                                </div>
                                <textarea id="txtReason" rows="3" class="form-control" placeholder="Reason of the Job"></textarea>

                            </div>
                            <div class="col-md-4">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-12 col-form-label">.</label>
                                </div>
                                <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 14px">
                                    <tr>
                                        <th style="width: 33.3%">GM</th>
                                        <th style="width: 33.3%">FM < 250 K</th>
                                        <th style="width: 33.3%">President 250 K Up</th>

                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbP5GM">
                                                -<br />
                                                -</label>
                                        </td>
                                        <td>
                                            <label id="lbP5FM">
                                                -<br />
                                                -</label>
                                        </td>
                                        <td>
                                            <label id="lbP5VIP">
                                                -<br />
                                                -</label>
                                        </td>
                                    </tr>
                                </table>


                            </div>


                        </div>

                        <div class="row mb-1">
                            <div class="col-md-9" style="border: 1px dotted; margin-left: 15px; border-color: #ff0000">
                                <div class="row">



                                    <div class="col-md-3">
                                        <span class="fw-bold" style="color: #ff0000">6) Urgent case
                                        </span>
                                        <textarea rows="3" id="txtResonAcceptUrgent" class="form-control"> </textarea>

                                    </div>
                                    <div class="col-md-6">
                                        <span class="fw-bold" style="color: white">.
                                        </span>

                                        <table class="table table-bordered text-center" style="font-size: 14px">

                                            <tr>
                                                <th style="width: 33.3%">GM</th>
                                                <th style="width: 33.3%">FM < 250 K</th>
                                                <th style="width: 33.3%">President 250 K Up</th>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <label id="lbGMApproveUrgent">
                                                        -<br />
                                                        -</label>
                                                </td>
                                                <td>
                                                    <label id="lbFMApproveUrgent">
                                                        -<br />
                                                        -</label>


                                                </td>
                                                   <td>
                                 <label id="lbVIPApproveUrgent">-<br />
                                     -</label>
                             </td>
                                            </tr>

                                        </table>
                                        <table class="table table-sm table-bordered table-responsive-sm text-center" style="display:none; font-size: 12px" id="tb2">
                                            <tr>
                                                <th colspan="6">Evidence that request set approval from FM up by phone.</th>
                                            </tr>
                                            <tr>
                                                <td style="width: 9%">Phone from</td>
                                                <td style="width: 20%">
                                                    <input id="txtPhoneForm" type="text" class="form-control form-control-sm" /></td>
                                                <td style="width: 9%">To</td>
                                                <td style="width: 20%">
                                                    <input id="txtPhoneTo" type="text" class="form-control form-control-sm" /></td>
                                                <td style="width: 9%">Date Time</td>
                                                <td style="width: 20%; position: relative">
                                                    <div>
                                                        <input id="txtPhoneDate" type="text" class="form-control form-control-sm" />
                                                    </div>
                                                </td>
                                            </tr>

                                        </table>
                                    </div>
                                    <div class="col-md-3">
                                        <span class="fw-bold" style="color: white">.
                                        </span>
                                        <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 14px; width: 50%">

                                            <tr>
                                                <th style="width: 50%">GM TDM</th>



                                            </tr>
                                            <tr>
                                                <td>
                                                    <label id="lbGMTdmApproveUrgent">
                                                        -<br />
                                                        -</label>
                                                </td>


                                            </tr>

                                        </table>
                                        <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 14px;">

                                            <tr>
                                                <th style="width: 50%">Manager</th>
                                                <th style="width: 50%">J3 Up</th>


                                            </tr>
                                            <tr>
                                                <td>
                                                    <label id="lbMgrTdmApproveUrgent">
                                                        -<br />
                                                        -</label>
                                                </td>
                                                <td>
                                                    <label id="lbJ3UpTdmApproveUrgent">
                                                        -<br />
                                                        -</label>
                                                </td>

                                            </tr>

                                        </table>
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-2">
                                <label>7) PO Process TDM Job Order</label>

                                <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px; width: 100%">

                                    <tr>
                                        <th style="width: 70%">Order No.</th>
                                        <th style="width: 30%">PO By</th>
                                    </tr>

                                    <tr>
                                        <td>
                                            <div class="input-group input-group-sm mb-3">
                                                <input type="text" id="txtPO" name="txtPO" class="form-control form-control-sm" value="JA123456789" readonly />
                                            </div>
                                        </td>
                                        <td>
                                            <label id="lbP6PO">
                                                -
                                                <br />
                                                -
                                            </label>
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

