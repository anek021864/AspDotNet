<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MgrApproveDeliverySlip.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.TDM.MgrApproveDeliverySlip" %>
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
        var change = false;
        function setApproval(issueNo) {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            var jsonData = JSON.stringify(issueNo);

            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process5/GetApprovalDeliverySlip", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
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
                                title: "Id",
                                width: "5%",
                                data: "id"
                            },
                            {
                                targets: 1,
                                title: "Approve",
                                width: "20%",
                                data: "name"
                            },
                            {
                                targets: 2,
                                title: "Date",
                                width: "15%",
                                data: "dateApprove"
                            },
                            {
                                targets: 3,
                                title: "Status",
                                data: "status"
                            },
                            {
                                targets: 4,
                                title: "Remark",
                                data: "remark"
                            },

                        ],

                    });

                    $("#pDivisionName").html(response[0].firstName);
                    $("#lbTdmIssue").html(response[0].firstName + "<br/>" + response[0].dateApprove);
                    $("#lbTdmCheck").html(response[1].firstName + "<br/>" + response[1].dateApprove);
                    $("#lbTdmMgrCostDifApprove").html(response[2].firstName + "<br/>" + response[2].dateApprove);
                    $("#lbTdmGmCostDifApprove").html(response[3].firstName + "<br/>" + response[3].dateApprove);

                    $("#lbPdeGmCostDifApprove").html(response[4].firstName + "<br/>" + response[4].dateApprove);
                    $("#lbFMCostDifApprove").html(response[5].firstName + "<br/>" + response[5].dateApprove);
                    $("#lbPresidentCostDifApprove").html(response[6].firstName + "<br/>" + response[6].dateApprove);

                    $("#lbPdeReceive").html(response[8].firstName + "<br/>" + response[8].dateApprove);
                    $("#lbPdeAccept").html(response[9].firstName + "<br/>" + response[9].dateApprove);
                    $("#lbJ4PdeApprove").html(response[10].firstName + "<br/>" + response[10].dateApprove);
                    $("#lbPdeApprove").html(response[11].firstName + "<br/>" + response[11].dateApprove);

                    // $("#lbPdeApprove").html(response[12].firstName + "<br/>" + response[12].dateApprove);



                    $("#lbTdmClose1").html("-" + "<br/>" + "-");
                    $("#lbTdmClose2").html("-" + "<br/>" + "-");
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
        function setData__(response) {
            var table1 = $('#tbPartList').DataTable({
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
                        title: "No",
                        width: "2%",
                        "data": "id",
                        render: function (data, type, row, meta) {
                            return meta.row + meta.settings._iDisplayStart + 1;
                        }
                    },
                    {
                        targets: 1,
                        title: "Request No",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.jobNumber;
                        }
                    },
                    {
                        targets: 2,
                        title: "Order",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.orderNo;
                        }
                    },
                    {
                        targets: 3,
                        title: "Part No",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.partNo;
                        }
                    },
                    {
                        targets: 4,
                        title: "Part Name",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.partName;
                        }
                    },
                    {
                        targets: 5,
                        title: "Design Cost",

                        data: function (row, type, val, meta) {
                            return formatCurrency(row._jobRequest.designCost);
                        }
                    },
                    {
                        targets: 5,
                        title: "Q'Ty",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.qty;
                        }
                    },
                    {
                        targets: 6,
                        title: "Estimate Price",

                        data: function (row, type, val, meta) {
                            return formatCurrency(row._deleverySlip.unitPriceTdm);
                        }
                    },
                    {
                        targets: 6,
                        title: "Actual Price",

                        data: function (row, type, val, meta) {
                            return formatCurrency(row._deleverySlip.unitPriceTdm);
                        }
                    },
                    {
                        targets: 7,
                        title: "Amount",
                        data: function (row, type, val, meta) {
                            return formatCurrency(row._deleverySlip.amountTdm);
                        }
                    },
                    {
                        targets: 8,
                        title: "Total Amount(Bath) ",
                        data: function (row, type, val, meta) {

                            var totalAmountTdm = parseFloat(row._deleverySlip.totalAmount);

                            return formatCurrency(totalAmountTdm);
                        }
                    },
                ],

            });

            //$("#pDivision").text(response[0]._deleverySlip.division);

            $("#pIssueNo").text(response[0]._deleverySlip.issueNo);
            $("#pIssueDate").text(response[0]._deleverySlip.issueDate);
            $("#pAttention").text(response[0]._deleverySlip.attention);
            $("#pAttentionName").text(response[0]._deleverySlip.divContactName);
            $("#pIssueDelivery").text(response[0]._deleverySlip.issue_Delivery);


            $("#hiddenJobNumber").val(response[0]._jobRequest.jobNumber);


            var designCost = parseFloat(response[0]._jobRequest.designCost);
            var totalAmountTdm = parseFloat(response[0]._deleverySlip.totalAmount);
            var unitPricePDE = parseFloat(response[0]._jobRequest.unitPrice);
            var totalAmountPde = unitPricePDE + designCost;
            change = false;
            if (totalAmountTdm >= 20000) {
                if (totalAmountPde < 20000) {
                    change = true;
                    //alert("Please input data Expand to Eqiupment");
                }
            }
            else {
                if (totalAmountPde >= 20000) {
                    change = true;
                    //alert("Please input data Eqiupment to Expand ");
                }

            }


            $("#lbDesignCost").text(formatCurrency(designCost));
            $("#lbChageWC").text(response[0]._jobRequest.chargeWc);
            $("#lbAccountCode").text(response[0]._jobRequest.accountCode);
            $("#lbBGCode").text(response[0]._jobRequest.budgetCode);
            $("#lbSubledger").text(response[0]._jobRequest.subledger);
            $("#lbTotalAmountPde").text(formatCurrency(totalAmountPde));


            //var totalAmountTdm = parseFloat(response[0]._jobRequest.unitPrice) + parseFloat(designCost);
            //$("#lbAmount").text(formatCurrency(response.amount));
            //$("#lbTotalAmount").text(formatCurrency(totalAmountTdm));
            $("#lbTotalAmountTdm").text(formatCurrency((response[0]._deleverySlip.totalAmount)));


            $("#lbEstPriceTdm").text(formatCurrency(response.totalCost));
            var actualPriceTdm = parseFloat(response.unitPrice)
            $("#lbActualPriceTdm").text(formatCurrency(actualPriceTdm));



            $("#txtDifReason").val(response[0]._deleverySlip.reasonCostDif);
            $("#txtWCIntra").val(response[0]._deleverySlip.payWc);
            $("#txtAccountCodeIntra").val(response[0]._deleverySlip.accountCode);
            $("#txtBGCodeIntra").val(response[0]._deleverySlip.budgetCode);
            $("#txtSubledgerIntra").val(response[0]._deleverySlip.subledger);

        }
        function setData(response) {
            var table1 = $('#tbPartList').DataTable({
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
                        title: "Item",
                        width: "2%",
                        "data": "id",
                        render: function (data, type, row, meta) {
                            return meta.row + meta.settings._iDisplayStart + 1;
                        }
                    },
                    {
                        targets: 1,
                        title: "Request No",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.jobNumber;
                        }
                    },
                    {
                        targets: 2,
                        title: "Orde No",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.orderNo;
                        }
                    },
                    {
                        targets: 3,
                        title: "Part No",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.partNo;
                        }
                    },
                    {
                        targets: 4,
                        title: "Part Name",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.partName;
                        }
                    },
                    //{
                    //    targets: 5,
                    //    title: "Design Cost",

                    //    data: function (row, type, val, meta) {
                    //        return formatCurrency(row._jobRequest.designCost);
                    //    }
                    //},
                    {
                        targets: 5,
                        title: "Q'Ty",

                        data: function (row, type, val, meta) {
                            return row._jobRequest.qty;
                        }
                    },
                    {
                        targets: 6,
                        title: "Target TDM (Amount)",

                        data: function (row, type, val, meta) {
                            return formatCurrency(row._jobRequest.totalCost);
                        }
                    },
                    {
                        targets: 7,
                        title: "Unit price",
                        data: function (row, type, val, meta) {
                            return formatCurrency(row._deleverySlip.unitPriceTdm);
                        }
                    },
                    {
                        targets: 8,
                        title: "Amount",
                        data: function (row, type, val, meta) {
                            return formatCurrency(row._deleverySlip.amountTdm);
                        }
                    },
                    //{
                    //    targets: 10,
                    //    title: "Total Amount",
                    //    data: function (row, type, val, meta) {
                    //        return formatCurrency(row._deleverySlip.totalAmount);
                    //    }
                    //}

                ],

            });


            $("#pIssueNo").text(response[0]._deleverySlip.issueNo);
            $("#pIssueDate").text(response[0]._deleverySlip.issueDate);
            $("#pAttention").text(response[0]._deleverySlip.attention);
            $("#pAttentionName").text(response[0]._deleverySlip.divContactName);
            $("#pIssueDelivery").text(response[0]._deleverySlip.issue_Delivery);


            $("#hiddenJobNumber").val(response[0]._jobRequest.jobNumber);


            var designCost = parseFloat(response[0]._jobRequest.designCost);
            $("#lbDesignCost").text(formatCurrency(designCost));
            $("#lbChageWC").text(response[0]._jobRequest.chargeWc);
            $("#lbAccountCode").text(response[0]._jobRequest.accountCode);
            $("#lbBGCode").text(response[0]._jobRequest.budgetCode);
            $("#lbSubledger").text(response[0]._jobRequest.subledger);
            $("#lbTotalAmountPde").text(formatCurrency(response[0]._jobRequest.unitPrice));
            $("#lbTotalAmountTdm").text(formatCurrency((response[0]._deleverySlip.unitPriceTdm)));
            $("#txtDifReason").val(response[0]._deleverySlip.reasonCostDif);
            $("#lbRemarkDesignCost").text("Design cost " + formatCurrency(designCost) + " THB");

            $("#txtWCIntra").val(response[0]._deleverySlip.payWc);
            $("#txtAccountCodeIntra").val(response[0]._deleverySlip.accountCode);
            $("#txtBGCodeIntra").val(response[0]._deleverySlip.budgetCode);
            $("#txtSubledgerIntra").val(response[0]._deleverySlip.subledger);
        }
        function setDetail(jobNumber) {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            var jsonData = JSON.stringify(jobNumber);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process5/GetDataDeliverySlipByID", // URL ของ API endpoint ที่ต้องการเรียกใช้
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
                    setApproval($("#pIssueNo").text());
                    setReceiveHistory();
                    $("#modalDetailJob").modal();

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
        var insResult = "";
        function setReceiveHistory() {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            var jsonData = JSON.stringify($("#pIssueNo").text());
            getCookie('token');
            checkToken(URLAPI);

            let userString = sessionStorage.getItem('user');

            // Parse the string back into an object
            let user = JSON.parse(userString);

            $.ajax({
                url: URLAPI + "Process5/GetDataReceiveHistory", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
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
                    //const data = [
                    //    { name: 'สมชาย', age: 30 },
                    //    { name: 'สมหญิง', age: 25 },
                    //    { name: 'สมคิด', age: 35 }
                    //];

                    //// ... (โค้ดสร้างตารางเหมือนเดิม)

                    //// สร้างแถวข้อมูลจาก Array
                    //data.forEach(person => {
                    //    const row = document.createElement('tr');
                    //    const nameCell = document.createElement('td');
                    //    const ageCell = document.createElement('td');
                    //    nameCell.textContent = person.name;
                    //    ageCell.textContent = person.age;
                    //    row.appendChild(nameCell);
                    //    row.appendChild(ageCell);
                    //    table.appendChild(row);
                    //});



                    insResult = response[response.length - 1].inspectionResult;
                    // alert(insResult);
                    var table = $('#tbReceiveHistory').DataTable({
                        responsive: true,
                        destroy: true,
                        dom: 't',
                        pageLength: -1,
                        "orderable": false,
                        autoWidth: false,
                        data: response,
                        //columnDefs: [
                        //    {
                        //        orderable: false,
                        //        className: 'select-checkbox',
                        //        targets: 0
                        //    }

                        //],
                        //select: {
                        //    'style': 'multi',
                        //    selector: 'td:first-child',
                        //    type: "checkbox"
                        //}, 

                        columns: [
                            //{
                            //    "targets": 0,
                            //    "data": "active",
                            //    render: function (row, type, val, meta) {

                            //        return "";

                            //    }
                            //},
                            {
                                targets: 0,
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            //{
                            //    targets: 1,
                            //    title: "IssueNo",
                            //    width: "5%",
                            //    data: "issueNo"
                            //},
                            {
                                targets: 1,
                                title: "Receive",
                                data: "receiveBy"
                            },
                            {
                                targets: 2,
                                title: "Date",
                                data: "receiveDate"
                            },
                            {
                                targets: 3,
                                title: "Inspection",
                                data: "inspectionBy"
                            },
                            {
                                targets: 4,
                                title: "Date",
                                data: "inspectionDate"
                            },
                            {
                                targets: 5,
                                title: "Reject (Q'ty)",
                                data: "reject"
                            },
                            {
                                targets: 6,
                                title: "Result",
                                data: "inspectionResult"
                            },

                        ],

                    });

                    ////for (i = 0; i < table.rows().count(); i++) {



                    ////    table.row(':eq("' + i + '")', { page: 'current' }).column(0).removeClass('select-checkbox');
                    ////}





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
        function bindData() {
            var checkApi = true;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'

            var jsonData = JSON.stringify("5.1");
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({

                url: URLAPI + "Process5/GetDataDeliverySlip", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json',
                },
                dataType: "json",
              //  sync: false,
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

                    var table1 = $('#tbDeliverySlipList').DataTable({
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
                                title: "Issue",
                                width: "10%",
                                data: function (row, type, val, meta) {
                                    return row._deleverySlip.issueNo;
                                }
                            },
                            {
                                targets: 1,
                                title: "Job No",
                                width: "10%",
                                data: function (row, type, val, meta) {
                                    return row._jobRequest.jobNumber;
                                }
                            },
                            {
                                targets: 2,
                                title: "PO",
                                width: "5%",
                                data: function (row, type, val, meta) {
                                    return row._jobRequest.orderNo;
                                }
                            },
                            {
                                targets: 3,
                                title: "Part No",
                                width: "20%",
                                data: function (row, type, val, meta) {
                                    return row._jobRequest.partNo;
                                }

                            },
                            {
                                targets: 4,
                                title: "Part Name",
                                data: function (row, type, val, meta) {
                                    return row._jobRequest.partName;
                                }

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
                                targets: 5,
                                width: "7%",
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDetail(" + '"' + row._jobRequest.jobNumber + '"' + ");'><i class='fa fa-check'></i> Click</button>";
                                }
                            }
                        ],
                    });
                    $('#tbDeliverySlipList thead tr:eq(0) th').each(function (i) {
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
        function call_api_process5_receive_job() {
            var multiData = {};

            var status = "5.2";
            if (insResult == "NG") {
                status = "100";
            }

            multiData = {
                "deliverySlip": {
                    "issueNo": $("#pIssueNo").text(),
                    "currentStatusId": status,
                    "jobNumber": $("#hiddenJobNumber").val(),
                    "payWc": $("#txtWCIntra").val(),
                    "accountCode": $("#txtAccountCodeIntra").val(),
                    "budgetCode": $("#txtBGCodeIntra").val(),
                    "subledger": $("#txtSubledgerIntra").val(),
                    //"inspectionResult": $("input[name='Inspection']:checked").val()
                },
                "deliverySlipApproval": {
                    "issueNo": $("#pIssueNo").text(),
                    "userId": sessionStorage.Empno,
                    "statusId": status,
                    "approveDate": moment().format('D/M/YYYY'),
                    "remark": "",

                },
                "receiveHistory": {
                    "issueNo": $("#pIssueNo").text(),
                    "times": "",
                    "receive": $("#txtInsReceive").val(),
                    "accept": $("#txtInsAccept").val(),
                    "reject": $("#txtInsReject").val(),
                    //"inspectionResult": $("input[name='Inspection']:checked").val(),
                    "receiveDate": "",
                    "receiveBy": sessionStorage.Empno,
                    "inspectionDate": "",
                    "inspectionBy": "",
                    //"attachFile": pdfFile,
                }
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/"
            var jsonData = JSON.stringify(multiData);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process5/MgrApproveDeliverySlip", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
                },
                beforeSend: function () {
                    $('#modalDetailJob').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                //async: false,
                data: jsonData,

                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                    if (xhr.status == "200") {
                       // $('#modalDetailJob').modal('toggle');
                        alert(xhr.statusText);
                        bindData();
                    }
                    else {
                        alert(xhr.statusText);
                    }
                    $(':loading').loading('stop');
                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    else if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    else if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }
                    else {
                        alert(error.statusText);
                    }
                    $(':loading').loading('stop');
                }
            });

        }
        function call_api_process5_return_job(str) {
            var multiData = {};

            multiData = {
                "deliverySlip": {
                    "issueNo": $("#pIssueNo").text(),
                    "currentStatusId": "102",
                    "jobNumber": $("#hiddenJobNumber").val(),
                    "payWc": $("#txtWCIntra").val(),
                    "accountCode": $("#txtAccountCodeIntra").val(),
                    "budgetCode": $("#txtBGCodeIntra").val(),
                    "subledger": $("#txtSubledgerIntra").val(),
                    //"inspectionResult": $("input[name='Inspection']:checked").val()
                },
                "deliverySlipApproval": {
                    "issueNo": $("#pIssueNo").text(),
                    "userId": sessionStorage.Empno,
                    "statusId": "102",
                    "approveDate": moment().format('D/M/YYYY'),
                    "remark": str,

                },
                "receiveHistory": {
                    "issueNo": $("#pIssueNo").text(),
                    "times": "",
                    "receive": $("#txtInsReceive").val(),
                    "accept": $("#txtInsAccept").val(),
                    "reject": $("#txtInsReject").val(),
                    //"inspectionResult": $("input[name='Inspection']:checked").val(),
                    "receiveDate": "",
                    "receiveBy": sessionStorage.Empno,
                    "inspectionDate": "",
                    "inspectionBy": "",
                    //"attachFile": pdfFile,
                }
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/"
            var jsonData = JSON.stringify(multiData);
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                url: URLAPI + "Process5/MgrApproveDeliverySlip", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json'
                },
                beforeSend: function () {
                    $('#modalDetailJob').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                async: false,
                data: jsonData,

                success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                    if (xhr.status == "200") {
                         
                        alert(xhr.statusText);
                        bindData();
                    }
                    else {
                        alert(xhr.statusText);
                    }
                    $(':loading').loading('stop');
                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                    if (error.status == "405") {
                        alert(error.responseText); // แสดง error message ใน console''
                    }
                    else if (error.status == "404") {
                        alert(error.statusText); // แสดง error message ใน console''
                    }
                    else if (error.status == "401") {
                        alert(error.statusText);
                        alert("Time out. Please logout and login again.");
                    }
                    else {
                        alert(error.statusText);
                    }
                    $(':loading').loading('stop');
                }
            });
        }

   
        function calculate() {
            var result = parseFloat($("#txtInsReceive").val()) - parseFloat($("#txtInsAccept").val());
            $("#txtInsReject").val(result.toFixed(0));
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
            $('body').on('click', '#btnApproveDeliverySlip', function () {

                if (sessionStorage.BrandID != "M1" && sessionStorage.BrandID != "M2" && sessionStorage.BrandID != "ADMIN") {
                    alert("You are not authorized.!");
                    return false;
                }
                if (change == true) {
                    if ($("#txtWCIntra").val() == "") {
                        $("#txtWCIntra").focus();
                        alert("Please input Pay WC !!!");
                        return false;
                    }
                    if ($("#txtAccountCodeIntra").val() == "") {
                        $("#txtAccountCodeIntra").focus();
                        alert("Please input Account Code !!!");
                        return false;
                    }
                    if ($("#txtBGCodeIntra").val() == "") {
                        $("#txtBGCodeIntra").focus();
                        alert("Please input Budget !!!");
                        return false;
                    }
                    if ($("#txtSubledgerIntra").val() == "") {
                        $("#txtSubledgerIntra").focus();
                        alert("Please input Subledger !!!");
                        return false;
                    }
                }
                //if (!confirm("Are you sure ?")) {
                //    return false;
                //}
                $("#modalDetailJob").modal('toggle');

                const swalWithBootstrapButtons = Swal.mixin({
                    customClass: {
                        confirmButton: "btn btn-success btn-lg",
                        cancelButton: "btn btn-danger btn-lg",
                        popup: 'my-custom-popup-class',
                        title: 'my-custom-title-class',
                        htmlContainer: 'my-custom-content-class'

                    },
                    buttonsStyling: false
                });
                swalWithBootstrapButtons.fire({
                    title: "Are you sure?",
                    text: "You won't be able to revert this!",
                    icon: "warning",
                    showCancelButton: true,
                    confirmButtonText: "Yes, Approve",
                    cancelButtonText: "No, Return Job",

                    reverseButtons: false
                }).then((result) => {
                    if (result.isConfirmed) {
                        call_api_process5_receive_job();
                        swal.close();

                    }
                    else if (result.dismiss === Swal.DismissReason.cancel) {

                        Swal.fire({
                            title: "Submit your Comment",
                            input: "text",
                            inputAttributes: {
                                autocapitalize: "off"
                            },
                            showCancelButton: true,
                            confirmButtonText: "Return",
                            showLoaderOnConfirm: true,
                            customClass: {
                                popup: 'my-custom-popup-class',
                                title: 'my-custom-title-class',
                                htmlContainer: 'my-custom-content-class'
                            }
                        }).then((result) => {
                            if (result.isConfirmed) {
                                call_api_process5_return_job(result.value);
                                swal.close()
                            }
                        });

                    }
                });
            });

            $('body').on('click', '#btnExport', function () {
                html2canvas(document.getElementById('divDeleverySlip')).then(canvas => {
                    const imgData = canvas.toDataURL('application/png'); // แปลงเป็น data URL
                    const link = document.createElement('a');
                    link.download = 'my-image.png'; // ตั้งชื่อไฟล์
                    link.href = imgData;
                    link.click();
                });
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
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Receive Job & Delivery slip <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />

    <div class="row" id="test">
        <div class="col-sm-12">

            <table id="tbDeliverySlipList" class="table table-bordered table-condensed table-striped display responsive nowrap" width="100%" style="font-size: 12px; width: 100%">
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

    <div id="modalDetailJob" class="modal" data-bs-focus="false">
        <div class="modal-dialog modal-lg" style="width: 99%">
            <div class="modal-content">
                <div class="modal-header">

                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                </div>
                <div class="modal-body">
                    <button class="btn btn-primary" type="button" id="btnExport">Export</button>
                    <div class="row" style="border: solid; border-width: 3px; margin: 4px; padding: 10px" id="divDeleverySlip">
                        <div class="row">
                            <div class="col-sm-12">
                                <b style="font-size: 20px">FOR USER</b>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-8">
                                <b style="font-size: 20px">CANON HI-TECH (THAILAND) LTD.</b>
                            </div>

                            <div class="col-sm-4">
                                <b style="font-size: 20px" class="label label-default">Delivery Slip</b>
                            </div>
                        </div>
                        <div class="row mb-1">
                            <div class="col-md-8">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-3 fw-bold">Division :</label>
                                    <p id="pDivision" class="col-sm-9 form-label">TOOL&DIE MENUFACTURING</p>
                                </div>
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-3 form-label">Sending :</label>
                                    <p id="pDivisionName" class="col-sm-9 form-label">Mr.Parinya</p>
                                </div>

                            </div>

                            <div class="col-md-4">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-5 col-form-label">Issue No :</label>
                                    <p id="pIssueNo" class="col-sm-7 ">2023-0365</p>
                                    <input type="hidden" id="hiddenJobNumber" />
                                </div>
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-5 col-form-label">Date :</label>
                                    <p id="pIssueDate" class="col-sm-7 ">30 may 2023</p>
                                </div>

                            </div>

                        </div>
                        <div class="row mb-1">
                            <div class="col-md-4">
                            </div>
                            <div class="col-md-4"></div>
                            <div class="col-md-4">
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-5 col-form-label">Attention :</label>
                                    <p id="pAttention" class="col-sm-7 ">PDE-RA</p>
                                </div>
                                <div class="form-group-sm row mb-0">
                                    <label class="col-sm-5 col-form-label">Contact(Users)</label>
                                    <p id="pAttentionName" class="col-sm-7 ">ANEK</p>
                                </div>

                            </div>

                        </div>

                        <div class="row mb-1">
                            <div class="col-md-12" style="overflow-x: auto">

                                <table id="tbPartList" class="table table-bordered table-striped table-responsive-sm display responsive nowrap" style="font-size: 12px; width: 100%">
                                </table>


                            </div>

                        </div>
                        <div class="row mb-1">
                            <div class="col-md-12" style="overflow-x: auto">

                                <table id="tbPartList2" class="table table-bordered table-responsive" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="5">Pde Estimate Price</th>
                                            <th colspan="5">Actual Price</th>
                                        </tr>
                                        <tr>

                                            <th style="width: 8%">Total Amount</th>
                                            <th style="width: 8%">Pay WC</th>
                                            <th style="width: 8%">Account Code</th>
                                            <th style="width: 10%">Budget Code</th>
                                            <th style="width: 8%">Subledger</th>
                                            <th style="width: 8%">Total Amount</th>
                                            <th style="width: 8%">Pay WC</th>
                                            <th style="width: 8%">Account Code</th>
                                            <th style="width: 10%">Budget Code</th>
                                            <th style="width: 8%">Subledger</th>

                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>


                                            <td>
                                                <label id="lbTotalAmountPde">0</label>
                                            </td>
                                            <td>
                                                <label id="lbChageWC">0</label>
                                            </td>

                                            <td>
                                                <label id="lbAccountCode">0</label>
                                            </td>
                                            <td>
                                                <label id="lbBGCode">0</label>
                                            </td>
                                            <td>
                                                <label id="lbSubledger">104010</label>
                                            </td>
                                            <td>
                                                <label id="lbTotalAmountTdm">0</label>
                                            </td>
                                            <td>
                                                <input readonly id="txtWCIntra" type="text" class="form-control form-control-sm fs-10" value="" />
                                            </td>
                                            <td>
                                                <input readonly id="txtAccountCodeIntra" type="text" class="form-control form-control-sm" value="" />
                                            </td>
                                            <td>
                                                <input readonly id="txtBGCodeIntra" type="text" class="form-control form-control-sm" value="" />
                                            </td>
                                            <td>
                                                <input readonly id="txtSubledgerIntra" type="text" class="form-control form-control-sm" value="" />
                                            </td>

                                        </tr>

                                    </tbody>
                                </table>
                            </div>
                            <div class="col-md-12" style="overflow-x: auto">
                                <label style="font-weight: bold">Remark :</label>
                                <label id="lbRemarkDesignCost">Design cost 0.00 THB</label>
                            </div>
                        </div>


                        <div class="row">
                            <input type="hidden" id="hiddenQty" />
                            <input type="hidden" id="hiddenTimes" />
                            <div class="col-md-12">
                                <label>Inspection</label>
                            </div>
                            <div class="col-md-6">
                                <table id="tbReceiveHistory" class="table table-striped" style="font-size: 13px">
                                    <thead>
                                        <tr>
                                           <%-- <th style="width: 3%"></th>
                                            <th style="width: 3%">#</th>
                                            <th>Issue No</th>
                                            <th>Receive By</th>
                                            <th>Receive Date</th>
                                            <th>Reject (Q'ty)</th>--%>

                                           
                                        </tr>
                                    </thead>
                                </table>
                            </div>
                            <%--  <div class="col-md-6">
                                <div class="col-md-3">
                                    <div class="form-check-inline">

                                        <label class="form-check-label" for="exampleRadios1">
                                            Received
                                        </label>
                                        <input type="number" id="txtInsReceive" class="form-control form-control-sm" onkeyup="calculate();" />
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-check-inline">

                                        <label class="form-check-label" for="exampleRadios1">
                                            Accepted
                                        </label>
                                        <input type="number" id="txtInsAccept" class="form-control form-control-sm" onkeyup="calculate();" />
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="form-check-inline">

                                        <label class="form-check-label" for="exampleRadios2">
                                            Rejected
                                        </label>
                                        <input type="number" id="txtInsReject" class="form-control form-control-sm" readonly />
                                    </div>
                                </div>
                            </div>--%>
                        </div>

                        <div class="row">
                            <div class="col-xxl-2 col-md-2 col-sm-12">
                                <table class="table table-bordered table-responsive-sm display responsive nowrap  text-center" style="font-size: 12px; width: 100%;">
                                    <thead>
                                        <tr>
                                            <th colspan="2">TDM Div.</th>
                                        </tr>
                                        <tr>
                                            <th style="width: 50%">Delivery By</th>
                                            <th style="width: 50%">Checked</th>
                                        </tr>

                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <label id="lbTdmIssue">
                                                    -<br />
                                                    -</label>

                                            </td>
                                            <td>
                                                <label id="lbTdmCheck">
                                                    -<br />
                                                    -</label>

                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-xxl-2 col-md-2 col-sm-12">
                                <table class="table table-bordered table-responsive-sm display responsive nowrap  text-center" style="font-size: 12px; width: 100%;">
                                    <thead>
                                        <tr>
                                            <th colspan="2">Cost Different</th>
                                        </tr>
                                        <tr>
                                            <th style="width: 50%">TDM Mgr.
                                            </th>
                                            <th style="width: 50%">TDM GM.
                                            </th>
                                        </tr>

                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <label id="lbTdmMgrCostDifApprove">
                                                    -<br />
                                                    -</label></td>
                                            <td>
                                                <label id="lbTdmGmCostDifApprove">
                                                    -<br />
                                                    -</label>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-xxl-3 col-md-3 col-sm-12" style="font-size: 12px">
                                <table class="table table-bordered table-responsive-sm display responsive nowrap  text-center" style="font-size: 12px;">
                                    <thead>
                                        <tr>
                                            <th colspan="3">Cost Differnt</th>
                                        </tr>
                                        <tr>
                                            <th style="width: 33.3%">PDE GM. </th>
                                            <th style="width: 33.3%">FM < 250 K</th>
                                            <th style="width: 33.3%">President 250 K Up</th>
                                        </tr>

                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <label id="lbPdeGmCostDifApprove">
                                                    -<br />
                                                    -</label>


                                            </td>
                                            <td>
                                                <label id="lbFMCostDifApprove">
                                                    -<br />
                                                    -</label></td>
                                            <td>
                                                <label id="lbPresidentCostDifApprove">
                                                    -<br />
                                                    -</label></td>
                                        </tr>
                                    </tbody>

                                </table>

                            </div>


                            <div class="col-xxl-3 col-md-3 col-sm-12" style="font-size: 10px">
                                <table class="table table-bordered table-responsive-sm display responsive nowrap  text-center" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="4">Requester</th>

                                        </tr>
                                        <tr>
                                            <th style="width: 25%">Receive</th>
                                            <th style="width: 25%">Inspection</th>
                                            <th style="width: 25%">Check</th>
                                            <th style="width: 25%">Approve</th>

                                        </tr>

                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <label id="lbPdeReceive">
                                                    -<br />
                                                    -</label>

                                            </td>
                                            <td>
                                                <label id="lbPdeAccept">
                                                    -<br />
                                                    -</label></td>
                                            <td>
                                                 <label id="lbJ4PdeApprove">
     -<br />
     -</label>
                                               
                                            </td>
                                            <td>
                                                 <button id="btnApproveDeliverySlip" class="btn btn-primary" type="button" style="width: 100%"><i class="fa fa-check-circle-o"></i> Mgr.</button>
                                               </td>

                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="col-xxl-2 col-md-2 col-sm-12" style="font-size: 12px">
                                <table class="table table-bordered table-responsive-sm display responsive nowrap  text-center" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="2">TDMA Dept. Close Job</th>
                                        </tr>
                                        <tr>
                                            <th style="width: 50%">Close(Kotei)</th>
                                            <th style="width: 50%">Close(Book)</th>
                                        </tr>

                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td>
                                                <label id="lbTdmClose1">
                                                    -<br />
                                                    -</label></td>
                                            <td>
                                                <label id="lbTdmClose2">
                                                    -<br />
                                                    -</label></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-xxl-2 col-md-2 col-sm-12">

                                <div class="form-group">
                                    <textarea readonly style="width: 100%" id="txtDifReason" name="txtDifReason" class="form-control" placeholder="Cost differrent reason "></textarea>

                                </div>

                            </div>

                        </div>



                    </div>
                    <div class="row">


                        <label class="col-sm-12 col-form-label">Approval story</label>
                        <div class="col-md-8" style="overflow-x: auto">
                            <table id="tbApproval" style="font-size: 12px" class="table table-bordered table-condensed table-striped display responsive nowrap">
                            </table>
                        </div>


                    </div>
                </div>
            </div>
        </div>


    </div>
    


</asp:Content>

