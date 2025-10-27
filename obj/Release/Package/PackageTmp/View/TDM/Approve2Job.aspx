<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Approve2Job.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.TDM.Approve2Job" %>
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
        var selectedValues1 = [];
        var selectedName1 = [];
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
                //sync: false,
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
                    if (xhr.status != "200") {
                        alert(xhr.status);
                        alert("Can't read data job request.Please try again or loguot and login again.");
                        checkApi = false;

                    }
                    if ($("#hiddentUrgent").val() == "N") {
                        $("#lbPrepare").html(response[0].firstName + "<br/>" + response[0].dateApprove);
                        $("#lbCheck").html(response[1].firstName + "<br/>" + response[1].dateApprove);
                        $("#lbApprove1").html(response[2].firstName + "<br/>" + response[2].dateApprove);
                        $("#lbApprove2").html(response[3].firstName + "<br/>" + response[3].dateApprove);
                        $("#lbP3Prepare").html(response[4].firstName + "<br/>" + response[4].dateApprove);
                        $("#lbP3Check").html(response[5].firstName + "<br/>" + response[5].dateApprove);
                        $("#lbP4Approve").html(response[6].firstName + "<br/>" + response[6].dateApprove);
                        $("#lbP5J3Up").html(response[7].firstName + "<br/>" + response[7].dateApprove);
                        $("#lbP5Mgr").html(response[8].firstName + "<br/>" + response[8].dateApprove);
                        $("#lbP5GM").html(response[9].firstName + "<br/>" + response[9].dateApprove);
                        $("#lbP5FM").html(response[10].firstName + "<br/>" + response[10].dateApprove);
                        $("#lbP5VIP").html(response[11].firstName + "<br/>" + response[11].dateApprove);


                        $("#lbGMPdeApproveUrgent").html("-" + "<br/>" + "-");
                        $("#lbFMApproveUrgent").html("-" + "<br/>" + "-");
                        $("#lbVIPApproveUrgent").html("-" + "<br/>" + "-");
                        $("#lbGMTdmApproveUrgent").html("-" + "<br/>" + "-");
                        $("#lbMgrTdmApproveUrgent").html("-" + "<br/>" + "-");
                        $("#lbJ3UpTdmApproveUrgent").html("-" + "<br/>" + "-");

                    }
                    else {
                        $("#lbPrepare").html(response[0].firstName + "<br/>" + response[0].dateApprove);
                        $("#lbCheck").html(response[1].firstName + "<br/>" + response[1].dateApprove);
                        $("#lbApprove1").html(response[2].firstName + "<br/>" + response[2].dateApprove);
                        $("#lbApprove2").html(response[3].firstName + "<br/>" + response[3].dateApprove);

                        $("#lbGMPdeApproveUrgent").html(response[4].firstName + "<br/>" + response[4].dateApprove);
                        $("#lbFMApproveUrgent").html(response[5].firstName + "<br/>" + response[5].dateApprove);
                        $("#lbVIPApproveUrgent").html(response[6].firstName + "<br/>" + response[6].dateApprove);
                        $("#lbGMTdmApproveUrgent").html(response[7].firstName + "<br/>" + response[7].dateApprove);
                        $("#lbMgrTdmApproveUrgent").html(response[8].firstName + "<br/>" + response[8].dateApprove);
                        $("#lbJ3UpTdmApproveUrgent").html(response[9].firstName + "<br/>" + response[9].dateApprove);

                        $("#lbP3Prepare").html("-" + "<br/>" + "-");
                        $("#lbP3Check").html("-" + "<br/>" + "-");
                        $("#lbP4Approve").html("-" + "<br/>" + "-");
                        $("#lbP5J3Up").html("-" + "<br/>" + "-");
                        $("#lbP5Mgr").html("-" + "<br/>" + "-");
                        $("#lbP5GM").html("-" + "<br/>" + "-");
                        $("#lbP5FM").html("-" + "<br/>" + "-");
                        $("#lbP5VIP").html("-" + "<br/>" + "-");


                        //$("#lbP3Prepare").html("-" + "<br/>" + "-");
                        //$("#lbP3Check").html("-" + "<br/>" + "-");
                        //$("#lbP4Approve").html("-" + "<br/>" + "-");
                        //$("#lbP5J3Up").html("-" + "<br/>" + "-");
                        //$("#lbP5Mrg").html("-" + "<br/>" + "-");
                        //$("#lbP5GM").html("-" + "<br/>" + "-");
                        //$("#lbP5FM").html("-" + "<br/>" + "-");
                        //$("#lbP5VIP").html("-" + "<br/>" + "-");
                        //$("#lbP6PO").html("-" + "<br/>" + "-");
                    }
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

            var totalCost = parseFloat(response.totalCost) + parseFloat(response.designCost);
            if (totalCost > 50000) {
                $("#divFMApprove").css("display", "block");
            }
            else {
                $("#divFMApprove").css("display", "none");
            }
            $("#lbTargetCost").text(formatCurrency(response.targetCost));
            $("#lbVariableCost").text(formatCurrency(response.variableCost));
            $("#lbProcessCost").text(formatCurrency(response.processCost));
            $("#lbTotalCost").text(formatCurrency(response.totalCost));
            $("#lbVsTarget").text(formatCurrency(response.vstarget));
            $("#lbRatio").text(response.ratio + " %");
            $("#txtReason").text(response.requesterAcceptReason);
            $("#hiddentUrgent").val(response.urgent);
            if (response.urgent == "Y") {

                $("#divBtnUrgent").css("display", "block");
                $("#divBtnNormal").css("display", "none");
                $("#divUrgent").css("display", "block");


                //$("#txtUrgentReason").text(response.urgentRemark);
                $("#txtResonAcceptUrgent").text(response.urgentRemark);
                $("#txtUrgentReason").css("display", "none");
                $("#divFMApproveUrgent").css("display", "block");

            }
            else {
                $("#divBtnNormal").css("display", "block");
                $("#divBtnUrgent").css("display", "none");
                $("#divUrgent").css("display", "none");
                $("#txtResonAcceptUrgent").text("");
                $("#txtUrgentReason").css("display", "none");
                $("#divFMApproveUrgent").css("display", "none");


            }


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
            setFM();
            setFMUrgent();
            setUrgentApprove();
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
                    // setFM();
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
            var jsonData = JSON.stringify("9,1004");
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process3/GetJobRequest", // URL ของ API endpoint ที่ต้องการเรียกใช้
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
                        destroy: true,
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

            var statusId = "10";
            var approveNext = $("#selFM").val();
            var evidence = "N";
            //if ($("#hiddentUrgent").val() == "Y") {
            //    statusId = "1005";
            //    approveNext = $("#selFMUrgent").val();

            //}
            if ($("#selFMUrgent").val() == "0") {
                evidence = "Y";
            }
            var multiData = {};

            multiData = {
                "approval": {
                    "jobNumber": jobNumber,
                    "userId": sessionStorage.Empno,
                    "statusId": statusId,
                    "approveDate": moment().format('D/M/YYYY'),
                    "remark": ""
                },
                "jobRequest": {
                    "jobNumber": jobNumber,
                    "orderID": "string",
                    "currentStatusID": statusId,
                    "approveNext": approveNext,
                    "evidencePhone": evidence,
                    "phoneFrom": $("#txtPhoneFrom").val(),
                    "phoneTo": $("#txtPhoneTo").val(),
                    "phoneDate": $("#txtPhoneDate").val(),
                }
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            // URLAPI = "http://localhost:5246/";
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
                        alert(xhr.statusText);
                        window.location = "../../View/TDM/Approve2Job.aspx";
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
        function call_api_process3_accept_urgent_job(jobNumber) {

            var statusId = "1005";
            var approveNext = $("#selFM").val();
            var evidence = "N";
            //if ($("#hiddentUrgent").val() == "Y") {
            //    statusId = "1005";
            //    approveNext = $("#selFMUrgent").val();

            //}
            if ($("#selFMUrgent").val() == "0") {
                evidence = "Y";
            }

            var listApproval = [];

            var approve1 = {
                "jobNumber": jobNumber,
                "userId": sessionStorage.Empno,
                "statusId": statusId,
                "approveDate": moment().format('D/M/YYYY'),
                "remark": ""
            };
            listApproval.push(approve1);


            $.each(selectedValues1, function (selectedValues1, value) {


               

                var result = value.split(",");
                //var statusId = "1006";
                if (result[1] == "FM") {
                    statusId = "1006";
                }
                else if (result[1] == "PRESIDENT"){
                    statusId = "1006.1";
                }

                var approve = {
                    jobNumber: jobNumber,
                    userId: result[0],
                    statusId: statusId,
                    approveDate: $("#txtPhoneDate").val(),
                    remark: "Evidence by phone"
                };
                listApproval.push(approve);
            });
          
            var multiData = {};

            multiData = {
                "approval": listApproval,
                "jobRequest": {
                    "jobNumber": jobNumber,
                    "orderID": "string",
                    "currentStatusID": statusId,
                    "approveNext": approveNext,
                    "evidencePhone": evidence,
                    "phoneFrom": $("#txtPhoneFrom").val(),
                    "phoneTo": $("#txtPhoneTo").val(),
                    "phoneDate": $("#txtPhoneDate").val(),
                }
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
           // URLAPI = "http://localhost:5246/";
            var jsonData = JSON.stringify(multiData);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process3/RequesterGMApproveJob", // URL ของ API endpoint ที่ต้องการเรียกใช้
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
                        alert(xhr.statusText);
                        window.location = "../../View/TDM/Approve2Job.aspx";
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
                    "remark": $("#txtReasonCancel").val()
                },
                "jobRequest": {
                    "jobNumber": jobNumber,
                    "orderID": "string",
                    "currentStatusID": "104",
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
                //async: false,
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

        function setFM() {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            getCookie('token');
            checkToken(URLAPI);

            $("#selFM").empty();
            $.ajax({
                url: URLAPI + "Process3/GetDataFM", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json',
                },
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้


                    //  $("#selFM").append('<option value=' + "0" + '>' + "Evidence by phone" + '</option>');
                    $.each(response, function (response, value) {
                        $("#selFM").append('<option value=' + value.userId + '>' + value.firstname + " " + value.lastname + '</option>');

                    });


                    var FM = '<%=ConfigurationManager.ConnectionStrings["FM"].ConnectionString %>'
                    $("#selFM").val(FM)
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
        function setFMUrgent() {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            getCookie('token');
            checkToken(URLAPI);

            $("#selFMUrgent").empty();
            $.ajax({
                url: URLAPI + "Process3/GetDataFM", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json',
                },
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้


                    $("#selFMUrgent").append('<option value=' + "0" + '>' + "Evidence by phone" + '</option>');
                    $.each(response, function (response, value) {
                        $("#selFMUrgent").append('<option value=' + value.userId + '>' + value.firstname + " " + value.lastname + '</option>');

                    });


                    var FM = '<%=ConfigurationManager.ConnectionStrings["FM"].ConnectionString %>'
                    $("#selFMUrgent").val(FM)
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
        function setUrgentApprove() {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            getCookie('token');
            checkToken(URLAPI);

            $("#dropdown-menu").empty();
            $.ajax({
                url: URLAPI + "Process3/GetDataUrgentApprove", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json',
                },
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้

                    html = "";
                    $.each(response, function (response, value) {
                        
                        html += '<a class="dropdown-item" href="#">';
                        html += '<input type="checkbox" id="option1" value="' + value.userId + "," + value.brand + '" >';
                        html += '<label for="option1">' + "[ " + value.brand + " ] " + value.firstname + " " + value.lastname+ ' </label>';
                        html += '</a>';

                    });
                    $('#dropdown-menu').append(html);       
                 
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

        $(document).ready(function () {
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            
            $("#txtPhoneDate").datetimepicker({ format: 'D/M/YYYY' });
            bindData();
            $('body').on('click', '#btnAccept', function () {

                if (sessionStorage.BrandID != "GM" && sessionStorage.BrandID != "HP1") {
                    alert("You are not authorized.!");
                    return false;
                }
                if (!confirm("Are you sure accept ?")) {
                    return false;
                }

                call_api_process3_accept_job($("#pJobNumber").text());
            });
            $('body').on('click', '#btnCancel', function () {
                if (sessionStorage.BrandID != "GM" && sessionStorage.BrandID != "HP1") {
                    alert("You are not authorized.!");
                    return false;
                }
                if ($("#txtReasonCancel").val() == "") {
                    alert("Please input reason for cancel !!!");
                    $("#txtReasonCancel").focus();
                    return false;
                }
                if (!confirm("Are you sure cancel ?")) {
                    return false;
                }

                call_api_process3_cancel_job($("#pJobNumber").text());

            });

            $('body').on('click', '#btnExport', function () {
                const element = document.getElementById('divJob');
                html2pdf()
                    .set({
                        margin: [10, 1, 1, 1],
                        filename: 'my-document.pdf',
                        image: { type: 'jpeg', quality: 0.98 },
                        html2canvas: { scale: 2 },
                        jsPDF: { unit: 'mm', format: [400, 500], orientation: 'landscape' },
                        //jsPDF: { unit: 'mm', format: "a3", orientation: 'landscape' },

                    })
                    .from(element)
                    .save();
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
                    ownloadEstimateCostMR($("#hiddenOrderId").val());
                }
                else {
                    DownloadEstimateCost($("#lbPartNo").html());
                }
            });

            
            $('body').on('click', '#dropdownMenuButton', function () {
                if ($("#selFMUrgent").val() != "0") {
                    alert("Please select Evidence by phone");
                    return false;
                }
            });
            $('body').on('click', '#btnAcceptUrgent', function () {

                if (sessionStorage.BrandID != "GM" && sessionStorage.BrandID != "HP1") {
                    alert("You are not authorized.!");
                    return false;
                }
                if ($("#selFMUrgent").val() == "0") {
                    if ($("#txtPhoneFrom").val() == "") {
                        $("#txtPhoneFrom").focus();
                        alert("Please input Phone from !!!");
                        return false;

                    }
                    //if ($("#txtPhoneTo").val() == "") {
                    //    $("#txtPhoneTo").focus();
                    //    alert("Please input Phone to !!!");
                    //    return false;
                    //}
                    if (selectedValues1.length == 0) {
                        alert("Please select Phon to");
                        $("#dropdownMenuButton").click();
                        return false;
                    }

                    if ($("#txtPhoneDate").val() == "") {
                        $("#txtPhoneDate").focus();
                        alert("Please input Phone date !!!");
                        return false;
                    }

                }
                if (!confirm("Are you sure ?")) {
                    return false
                }
                call_api_process3_accept_urgent_job($("#pJobNumber").text());
                //alert("OK");
            });
            $("#selFMUrgent").change(function () {
                if ($("#selFMUrgent").val() != "0") {
                    selecteBand = [];
                    selectedName1 = [];
                    selectedValues1 = [];

                    $('.dropdown-item input[type="checkbox"]').prop('checked', false)

                }
                $('#selectedValues').html(selectedName1.join('<br>'));
            });
            var selecteBand = [];
            $(document).on('change', '.dropdown-item input[type="checkbox"]', function () {
                selectedValues1 = [];
                selectedName1 = [];
                selecteBand = [];
                var checkInclude = $(this).val();
                var result = checkInclude.split(",");
                $('.dropdown-item input[type="checkbox"]:checked').each(function () {


                    // selecteBand.push(result[1]);

                    // alert($(this).val());
                    var checkInclude = $(this).val();
                    var result = checkInclude.split(",");
                    //alert(result[1]);
                    if (selecteBand.includes(result[1])) {
                         alert("Can't select duplicate position.");
                        $(this).prop('checked', false); // Uncheck the checkbox
                        
                    }
                    else {
                        selecteBand.push(result[1]);
                        selectedName1.push($(this).next('label').text());
                        selectedValues1.push($(this).val());
                    }
                    
                     
                });
                 
                $('#selectedValues').html(selectedName1.join('<br>'));
               
            });

        });
    </script>
    <style>
        .dropdown-menu {
            padding: 10px;
        }

        .dropdown-item {
            display: flex;
            align-items: center;
        }

            .dropdown-item label {
                margin-top: 10px; /* ปรับค่าตามต้องการ */
            }

            .dropdown-item input[type="checkbox"] {
                margin-right: 10px;
                margin-left: 10px;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Accept job TMD by GM <i class="glyphicon glyphicon-send"></i></div>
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
                     <button class="btn btn-primary" type="button" id="btnExport"> Export</button>
                    <div id="divJob">
                         
                        <div style="border: solid; padding: 8px; margin: 5px">
                            <div class="row mb-1">
                                <div class="col-sm-12 fw-bold text-center" style="font-size: 20px">
                                    <label>JIG TOOL AND EQUIPMENT REQUEST FORM TO TDM DIV.</label>
                                </div>
                                <input type="hidden" id="hiddenOrderId" />
                                <div id="divUrgent" class="col-sm-12 fw-bold text-center" style="font-size: 40px; display: none">
                                    <div class="col-md-4"></div>
                                    <div class="col-md-4">
                                        <input type="hidden" id="hiddentUrgent" />
                                        <label style="color: #ff0000">URGENT</label>
                                        <textarea id="txtUrgentReason" readonly class="form-control" rows="2" style="width: 100%"></textarea>
                                    </div>
                                    <div class="col-md-4"></div>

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
                                            <p id="pJobNumber" class="col-sm-7 ">-</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">Type ประเภทของงาน :</label>
                                            <p id="pTypeJob" class="col-sm-7 ">-</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">Classify จำแนกประเภท :</label>
                                            <p id="pClassify" class="col-sm-7 ">-</p>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-12 col-form-label">Cost chargt to ค่าใช้จ่าย</label>

                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">WC request :</label>
                                            <p id="pWCRequest" class="col-sm-7 ">-</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">Account code :</label>
                                            <p id="pAccountCode" class="col-sm-7 ">-</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">Subledger :</label>
                                            <p id="pSubledger" class="col-sm-7 ">-</p>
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
                                            <p id="pPlace" class="col-sm-7 ">-</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">Contact pers :</label>
                                            <p id="pContact" class="col-sm-7 ">-</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-5 col-form-label">Tel :</label>
                                            <p id="pTel" class="col-sm-7 ">-</p>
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
                                            <label class="col-sm-3 col-form-label">Memo/Attached document :</label>
                                            <p id="pMemo" class="col-sm-8 ">1 Set = 2 PCS</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-3 col-form-label">ประเภทสินค้า :</label>
                                            <p id="pCatProduct" class="col-sm-8 ">Part</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-3 col-form-label">รายละเอียดสินต้า :</label>
                                            <p id="pDetailProduct" class="col-sm-8 ">ชิ้นส่วนงานโลหะสำหรับรองรับการประกอบงาน</p>
                                        </div>
                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-3 col-form-label">หน้าที่ของสินค้า :</label>
                                            <p id="pFunctionProduct" class="col-sm-8 ">ชิ้นส่วนนำมาประกอบ แก้ไข รองรับการประกอบงาน</p>
                                        </div>

                                        <div class="form-group-sm row mb-0">
                                            <label class="col-sm-3 col-form-label">ขั้นตอนการใช้งาน :</label>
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
                                                <button type="button" id="btnDownloadDrawing" class="btn btn-default"><i class="fa fa-file"> &nbsp;Download</i></button></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <label>Inspection Standard :</label></td>
                                                <td>&nbsp;
                                                <button type="button" id="btnDownloadInspectionStandard" class="btn btn-default"><i class="fa fa-file"> &nbsp;Download</i></button></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <label>Estimat Cost :</label></td>
                                                <td>&nbsp;
                                                <button type="button" id="btnDownloadEstimateCost" class="btn btn-default"><i class="fa fa-file"> &nbsp;Download</i></button></td>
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
                                                    <label id="lbTargetCost"></label>
                                                </td>
                                                <td>
                                                    <label id="lbVariableCost"></label>
                                                </td>
                                                <td>
                                                    <label id="lbProcessCost"></label>
                                                </td>
                                                <td>
                                                    <label id="lbTotalCost"></label>
                                                </td>
                                                <td>
                                                    <label id="lbVsTarget"></label>
                                                </td>
                                                <td>
                                                    <label id="lbRatio"></label>
                                                </td>
                                                <td>
                                                    <label id="lbResult"></label>
                                                </td>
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
                                <div class="col-md-2">
                                    <div class="form-group-sm row mb-0">
                                        <label class="col-sm-12 col-form-label">.</label>
                                    </div>
                                    <textarea id="txtReason" rows="4" class="form-control" placeholder="Reason of the Job"></textarea>
                                    
                                </div>
                                <div class="col-md-5">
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
                                                <div id="divBtnNormal">
                                                    <button id="btnAccept" type="button" class="btn btn-primary"><i class="fa fa-check-square"></i><b>Accept</b></button>
                                                    <button id="btnReturn" type="button" class="btn btn-default "><i class="fa fa-stop-circle-o"></i><b>Cancel</b></button>
                                                </div>
                                            </td>
                                            <td>
                                                <div id="divFMApprove" >
                                                    <select id="selFM" class="form-control">
                                                        <option>Mr.Anek Kansanthia</option>
                                                    </select>
                                                </div>
                                            </td>
                                            <td>
                                                <label id="lbP5VIP">
                                                    Kanokwan<br />
                                                    11-Sep-2024</label>
                                            </td>
                                        </tr>
                                    </table>


                                </div>


                            </div>
                            <div class="row mb-1">
                                <div class="col-md-9" style="border: 1px dotted; margin-left:15px; border-color: #ff0000">
                                    <div class="row">
                                  

                                        <div class="col-md-3">
                                            <label class="col-sm-12" style="color: #ff0000">6) Urgent case</label>
                                            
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
                                                        <div id="divBtnUrgent">
                                                            <button id="btnAcceptUrgent" type="button" class="btn btn-primary"><i class="fa fa-check-square"></i><b>Accept</b></button>
                                                            <button id="btnReturnUrgent" type="button" class="btn btn-default "><i class="fa fa-stop-circle-o"></i><b>Return</b></button>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <%--   <label id="lbFMApproveUrgent">Kanokwan<br />
                                                            11-Sep-2024</label>--%>

                                                        <div id="divFMApproveUrgent">
                                                            <select id="selFMUrgent" class="form-control">
                                                                <option>Mr.Anek Kansanthia</option>
                                                            </select>
                                                        </div>
                                                    </td>
                                                       <td>
                                                        <label id="lbVIPApproveUrgent">Kanokwan<br />
                                                            11-Sep-2024</label>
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
                                                        <label id="lbGMTdmApproveUrgent">-<br />
                                                            -</label>
                                                    </td>


                                                </tr>

                                            </table>
                                      
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-3"></div>
                                        <div class="col-md-6">
                                            <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px" id="tb2">
                                                <tr>
                                                    <th colspan="5">Evidence that request set approval from FM up by phone.</th>
                                                </tr>
                                                <tr>
                                                    <%--<td style="width: 5%">Phone from</td>--%>
                                               <%--     <td style="width: 15%">
                                                        <input id="txtPhoneFrom" type="text" class="form-control form-control-sm" /></td>--%>
                                                    <td style="width: 5%">Phon To</td>
                                                    <td style="width: 40%">
                                                       <%-- <div class="col-md-4" style="text-align:left"> 
                                                            <input type="checkbox" name="urgent" value="N" >
                                                            FM<br />
                                                            <input type="checkbox" name="urgent" value="Y">
                                                            President
                                                        </div>--%>

                                                        <div class="dropdown">
                                                            <button class="btn btn-secondary dropdown-toggle" type="button" id="dropdownMenuButton" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                                                -- Please select --
       
                                                            </button>
                                                            <div class="dropdown-menu" aria-labelledby="dropdownMenuButton" style="width: 100%" id="dropdown-menu">
                                                                
                                                               <%-- <a class="dropdown-item" href="#">
                                                                    <input type="checkbox" id="option2" value="021864">
                                                                    <label for="option2">[ FM ] WATARU AOKI </label>
                                                                </a>
                                                                <a class="dropdown-item" href="#">
                                                                    <input type="checkbox" id="option3" value="021864">
                                                                    <label for="option3">[ President ] KENICHIRO KUBO </label>
                                                                </a>--%>
                                                            </div>


                                                        </div>
                                                         <div id="selectedValues">

                                                         </div>

                                                            <%--<input id="txtPhoneTo" type="text" class="form-control form-control-sm" />--%> 
                                                    </td>
                                                    <td style="width: 5%">Date Time</td>
                                                    <td style="width: 15%; position: relative">
                                                        <div>
                                                            <input id="txtPhoneDate" type="text" class="form-control form-control-sm" />
                                                        </div>
                                                    </td>
                                                </tr>

                                            </table>
                                        </div>
                                        <div class="col-md-3">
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

                                    <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 12px;width:100%";>

                                        <tr>
                                            <th style="width: 70%">Order No.</th>
                                            <th style="width: 30%">PO By</th>
                                        </tr>

                                        <tr>
                                            <td>
                                                <div class="input-group input-group-sm mb-3">
                                                    <input type="text" id="txtPO" name="txtPO" class="form-control form-control-sm" value="" readonly />
                                                </div>
                                            </td>
                                            <td>
                                                <label id="lbP6PO">
                                                    - <br />-
                                                </label>
                                            </td>


                                        </tr>

                                    </table>
                                </div>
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

