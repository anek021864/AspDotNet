<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckIntra.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.TDM.CheckIntra" %>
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
    function bindData() {
        var checkApi = true;
        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
        var dataTemp = {
            AccountCode: "",
            BudgetCode: "",
            ChargWC: "",
            ControlNumber: "-",
            CurrentStatusId: "1",
            IssueNo: "-",
            JobNumber: "",
            Subledger: "",
            UserId: "",
        
        };
       // URLAPI = "http://localhost:5246/";
         getCookie('token');
         checkToken(URLAPI);
       // var jsonData = JSON.stringify(IntraCompany);
         $.ajax({
             url: URLAPI + "Process6/GetWaitPrepareIntraCompany", // URL ของ API endpoint ที่ต้องการเรียกใช้
             type: 'POST',
             headers: {
                 'Authorization': 'Bearer ' + valAccess,
                 'Content-Type': 'application/json; charset=utf-8 ',
             },
             //dataType: "json",
             sync: true,
             data: JSON.stringify(dataTemp),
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
                     destroy : true,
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
                                 return "<button type='button' class='btn btn-primary btn-xs'  onclick='setData(" + '"' + row.jobNumber + '"' + ");'><i class='fa fa-check'></i> Click</button>";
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
    function setData(JobNumber) {
        var checkApi = true;
        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
        var dataTemp = {
            AccountCode: "",
            BudgetCode: "",
            ChargWC: "",
            ControlNumber: "-",
            CurrentStatusId: "0",
            IssueNo: "-",
            JobNumber: JobNumber,
            Subledger: "",
            UserId: "",

        };
       // URLAPI = "http://localhost:5246/";
        getCookie('token');
        checkToken(URLAPI);
        // var jsonData = JSON.stringify(IntraCompany);
        $.ajax({
            url: URLAPI + "Process6/GetIntraCompanyDetail", // URL ของ API endpoint ที่ต้องการเรียกใช้
            type: 'POST',
            headers: {
                'Authorization': 'Bearer ' + valAccess,
                'Content-Type': 'application/json; charset=utf-8 ',
            },
            //dataType: "json",
            sync: true,
            data: JSON.stringify(dataTemp),
            beforeSend: function () {
                $('body ').loading({
                    theme: 'dark',
                    message: 'Please wait...',
                    start: true
                });
            },
            success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                $("#lbControlNo").text(response.controlNumber);
                $("#lbDate").text(response.issueDate);
                $("#lbJobNumber").text(response.jobNumber);
                $("#lbPartNo").text(response.partNo);
                $("#lnPartName").text(response.partName);
                $("#lbJobType").text(response.jobType);
                $("#lbJobClassify").text(response.classify);

                $("#lbQty").text(response.qty);
                $("#lbDesignCost").text(response.designCost);
                $("#lbPrice").text(response.unitPrice);
                $("#lbChageWC").text(response.chargeWC);
                $("#lbAccountCode").text(response.accountCode);
                $("#lbBGCode").text(response.budgetCode);
                $("#lbSubledger").text(response.subledger);
                $("#lbPriceTdm").text(response.unitPriceTdm);


                $("#txtWCIntra").val(response.chargWCIntra);
                $("#txtAccountCodeIntra").val(response.accountCodeIntra);
                $("#txtBGCodeIntra").val(response.budgetCodeIntra);
                $("#txtSubledgerIntra").val(response.subledgerIntra);


                setApproval(JobNumber);
                $("#modalDetailIntra").modal();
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
    function validation() {

        if ($("#txtWCIntra").val() == "") {
            $("#txtWCIntra").focus();
            alert("Please input Change WC!");
            return false;
        }
        if ($("#txtAccountCodeIntra").val() == "") {
            $("#txtAccountCodeIntra").focus();
            alert("Please input Account Code!");
            return false;
        }
        if ($("#txtBGCodeIntra").val() == "") {
            $("#txtBGCodeIntra").focus();
            alert("Please input Bugget Code!");
            return false;
        }
        if ($("#txtSubledgerIntra").val() == "") {
            $("#txtSubledgerIntra").focus();
            alert("Please input Subledget!");
            return false;
        }
        if (!confirm("Are you sure ?")) {
            return false;
        }
        return true;
    }
    function setApproval(jobID) {
        $("#lbPrepare").html("-");
        //$("#lbTdmIssue").html("-" + "<br/>" + "-");
        //$("#lbTdmCheck").html("-" + "<br/>" + "-");
        //$("#lbPdeReceive").html("-" + "<br/>" + "-");
        //$("#lbPdeAccept").html("-" + "<br/>" + "-");
        //$("#lbTdmClose1").html("-" + "<br/>" + "-");
        //$("#lbTdmClose2").html("-" + "<br/>" + "-");
        var checkApi = true;
        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            getCookie('token');
            checkToken(URLAPI);
            $.ajax({
                type: "POST", // ส่ง request แบบ POST
                // url: "/Process6/GetApprovalIntraCompany", // URL ของ API endpoint ที่ต้องการเรียกใช้
                url: URLAPI + "Process6/GetApprovalIntraCompany", // URL ของ API endpoint ที่ต้องการเรียกใช้
                type: 'POST',
                headers: {
                    'Authorization': 'Bearer ' + valAccess,
                    'Content-Type': 'application/json; charset=utf-8 ',
                },
                //dataType: "json",
                sync: true,
                data: JSON.stringify(jobID), // ส่งข้อมูลแบบ JSON

                beforeSend: function () {
                    //Swal.fire({
                    //    title: "Download data!",
                    //    html: "Please wait",
                    //    timerProgressBar: true,
                    //    didOpen: () => {
                    //        Swal.showLoading();
                    //    }

                    //});
                },
                success: function (response) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้



                   // $("#lbPrepare").html(response[0].firstName);
                    $("#lbPrepare").html(response[0].firstName + "<br/>" + response[0].dateApprove);
                    //$("#lbTdmCheck").html(response[1].firstName + "<br/>" + response[1].dateApprove);
                    //$("#lbPdeReceive").html(response[2].firstName + "<br/>" + response[2].dateApprove);
                    //$("#lbPdeAccept").html(response[3].firstName + "<br/>" + response[3].dateApprove);
                    //$("#lbTdmClose1").html(response[4].firstName + "<br/>" + response[4].dateApprove);
                    //$("#lbTdmClose2").html(response[5].firstName + "<br/>" + response[5].dateApprove);


                    $('#tbApproval').DataTable({
                        //responsive: true,
                        //orderable: false,
                        dom: 't',
                        pageLength: 50,
                        responsive: true,
                        "orderable": false,
                        //  stateSave: true,
                        destroy: true,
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
                                    return row.name;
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


                        ],
                    });

                    //  Swal.close()

                },
                error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้

                    alert(error)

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

        $('body').on('click', '#btnConfirm', function () {
            
            //if (!validation()) {
            //    return false;
            //}
            $("#modalDetailIntra").modal('toggle');
            swal({
                title: "Are you sure?",
                text: "You won't be able to revert this!",
                type: "warning",
                showCancelButton: true,
                confirmButtonColor: "#DD6B55",
                confirmButtonText: "Yes, Approve !",
                cancelButtonText: "No, Return !",
                closeOnConfirm: false,
                closeOnCancel: false
            },
                function (isConfirm) {
                    if (isConfirm) {
                        var dataTemp = {
                            AccountCode: $("#txtAccountCodeIntra").val(),
                            BudgetCode: $("#txtBGCodeIntra").val(),
                            ChargWC: $("#txtWCIntra").val(),
                            ControlNumber: $("#lbControlNo").text(),
                            CurrentStatusId: "2",
                            IssueNo: "",
                            JobNumber: $("#lbJobNumber").text(),
                            Subledger: $("#txtSubledgerIntra").val(),
                            UserId: sessionStorage.Empno,

                        };
                        var checkApi = true;
                        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                        //URLAPI = "http://localhost:5246/";
                        getCookie('token');
                        checkToken(URLAPI);
                        // var jsonData = JSON.stringify(IntraCompany);
                        $.ajax({
                            url: URLAPI + "Process6/ApproveIntraCompany", // URL ของ API endpoint ที่ต้องการเรียกใช้
                            type: 'POST',
                            headers: {
                                'Authorization': 'Bearer ' + valAccess,
                                'Content-Type': 'application/json; charset=utf-8 ',
                            },
                            //dataType: "json",
                            sync: true,
                            data: JSON.stringify(dataTemp),
                            beforeSend: function () {
                                $('body ').loading({
                                    theme: 'dark',
                                    message: 'Please wait...',
                                    start: true
                                });
                            },
                            success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้


                                
                                swal("Success!", "Your approved Intra company .", "success");
                                bindData();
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
                    } else {
                        swal({
                            title: "Submit your Comment",
                           /* text: "Text:",*/
                            type: "input",
                            showCancelButton: true,
                            closeOnConfirm: false,
                            animation: "slide-from-top",
                            inputPlaceholder: "Write something"
                        },
                            function (isConfirm) {
                                if (isConfirm === null) return false;

                                if (isConfirm === "") {
                                    swal.showInputError("You need to write something!");
                                    return false
                                }
                                if (isConfirm != false) {
                                    var dataTemp = {
                                        AccountCode: $("#txtAccountCodeIntra").val(),
                                        BudgetCode: $("#txtBGCodeIntra").val(),
                                        ChargWC: $("#txtWCIntra").val(),
                                        ControlNumber: $("#lbControlNo").text(),
                                        CurrentStatusId: "101",
                                        IssueNo: isConfirm,
                                        JobNumber: $("#lbJobNumber").text(),
                                        Subledger: $("#txtSubledgerIntra").val(),
                                        UserId: sessionStorage.Empno,

                                    };
                                    var checkApi = true;
                                    var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                                    //URLAPI = "http://localhost:5246/";
                                    getCookie('token');
                                    checkToken(URLAPI);
                                    // var jsonData = JSON.stringify(IntraCompany);
                                    $.ajax({
                                        url: URLAPI + "Process6/ReturnIntraCompany", // URL ของ API endpoint ที่ต้องการเรียกใช้
                                        type: 'POST',
                                        headers: {
                                            'Authorization': 'Bearer ' + valAccess,
                                            'Content-Type': 'application/json; charset=utf-8 ',
                                        },
                                        //dataType: "json",
                                        sync: true,
                                        data: JSON.stringify(dataTemp),
                                        beforeSend: function () {
                                            $('body ').loading({
                                                theme: 'dark',
                                                message: 'Please wait...',
                                                start: true
                                            });
                                        },
                                        success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้



                                            swal("Success!", "Your Retuen Intra company .", "success");
                                            bindData();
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
                            });
                    }
                });
           
        });
    });
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Prepare Intra Company <i class="glyphicon glyphicon-send"></i></div>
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


   <div id="modalDetailIntra" class="modal"  data-bs-focus="false">
       <div class="modal-dialog modal-lg" style="width: 99%">
           <div class="modal-content">
               <div class="modal-header">
                   <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

               </div>
               <div class="modal-body">

                   <div class="row" style="border: solid; border-width: 3px; padding: 12px; margin: 8px">
                       <div class="row mb-4">
                           <div class="col-md-12">
                               <div class="form-group-sm row mb-0">
                                   <label class="col-sm-12 col fw-bold" style="color: black; font-size: 20px">INTRA COMPANY MEMMORANDUM</label>
                               </div>
                           </div>
                       </div>

                       <div class="row">
                           <div class="col-md-6">
                               <div class="form-group" style="color: black; font-size: 15px">
                                   <label class="fw-bold">SUBJECT :</label>
                             <%--      <label class="form-label">Change Expense to Equipment</label>--%>
                                   <div>
                                       <label class="radio-inline">
                                           <input type="radio" name="optradio" checked>Change Expense to Equipment
                                       </label>
                                       <label class="radio-inline">
                                           <input type="radio" name="optradio">Change Equipment to Expense
                                       </label>
                                    
                                   </div>
                               </div>

                           </div>
                           <div class="col-md-6 text-right">
                               <div class="form-group">

                                   <label class="fw-bold">Control No. :</label>
                                   <label class="form-label" id="lbControlNo">N560-2024-001</label>
                               </div>
                           </div>
                       </div>
                     <%--  <div class="row">
                           <div class="col-md-12">
                               <div class="form-group">
                                   <label class="fw-bold">DATE :</label>
                                   <label class="form-label" id="lbDate">2-Oct-2024</label>
                               </div>

                           </div>
                       </div>--%>
                       <div class="row">
                           <div class="col-md-12 mb-2">
                               <div class="form-group">
                                   <label class="fw-bold"><ins>Job Request Detail</ins></label>
                               </div>
                           </div>
                           <div class="col-md-4 col-sm-12">
                               <div class="form-group">
                                   <label class="fw-bold">Job number :</label>
                                   <label id="lbJobNumber" class="form-label">N560/240906-2921</label>
                               </div>
                           </div>
                           <div class="col-md-4 col-sm-12">
                               <label class="fw-bold">Part No. :</label>
                               <label id="lbPartNo" class="form-label">14A DF PIC CLUTCH UNIT ASSY JIG</label>
                           </div>
                           <div class="col-md-4 col-sm-12">
                               <label class="fw-bold">Part Name :</label>
                               <label id="lnPartName" class="form-label">QC5-XXXX-TEST-10</label>
                           </div>
                           <div class="col-md-4 col-sm-12">
                               <label class="fw-bold">Type ประเภทของงาน :</label>
                               <label id="lbJobType" class="form-label">ASS'Y JIG</label>
                           </div>
                           <div class="col-md-4 col-sm-12">
                               <label class="fw-bold">Classify จำแนกประเภท :</label>
                               <label id="lbJobClassify" class="form-label">INHOUSE_NEW</label>
                           </div>


                       </div>
                       <div class="row mt-4">
                           <div class="col-md-12" style="overflow-x: auto">
                               <table id="tbPartList" class="table table-bordered table-responsive" style="font-size: 14px; width: 100%">
                                   <thead>
                                       <tr>
                                           <th colspan="2"></th>
                                           <th colspan="5">OLD</th>
                                           <th colspan="5">NEW</th>
                                       </tr>
                                       <tr>


                                           <th style="width: 3%">Q'ty</th>
                                           <th style="width: 5%">Design Cost</th>
                                           <th style="width: 8%">Price</th>
                                           <th style="width: 8%">WC</th>
                                           <th style="width: 8%">Account Code</th>
                                           <th style="width: 10%">Budget Code</th>
                                           <th style="width: 8%">Subledger</th>
                                           <th style="width: 8%">Price</th>
                                           <th style="width: 8%">WC</th>
                                           <th style="width: 8%">Account Code</th>
                                           <th style="width: 10%">Budget Code</th>
                                           <th style="width: 8%">Subledger</th>
                                       </tr>
                                   </thead>
                                   <tbody>
                                       <tr>
                                           <td>
                                               <label id="lbQty">1</label>
                                           </td>
                                           <td>
                                               <label id="lbDesignCost">3000</label>
                                           </td>
                                           <td>
                                               <label id="lbPrice">17000</label>
                                           </td>
                                           <td>
                                               <label id="lbChageWC">N560</label>
                                           </td>
                                           <td>
                                               <label id="lbAccountCode">A212</label>
                                           </td>
                                           <td>
                                               <label id="lbBGCode"></label>
                                           </td>
                                           <td>
                                               <label id="lbSubledger">104010</label>
                                           </td>
                                           <td>
                                               <label id="lbPriceTdm">25000</label>
                                           </td>
                                           <td>
                                               <input readonly id="txtWCIntra" name="txtWCIntra" type="text" class="form-control form-control-sm" value="" />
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
                       </div>


                       <div class="row">
                           <div class="col-md-6">
                               <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 14px">
                                   <tr>
                                       <th colspan="3">PDE</th>
                                       <th>TDM</th>
                                   </tr>
                                   <tr>
                                       <th style="width: 25%">Prepare</th>
                                       <th style="width: 25%">Check</th>
                                       <th style="width: 25%">Approve</th>
                                       <th style="width: 25%">Accept</th>
                                   </tr>
                                   <tr>

                                       <td>
                                           <label id="lbPrepare">
                                               -<br />
                                               -</label></td>
                                       <td>
                                           <button id="btnConfirm" class="btn btn-primary" type="button" style="width: 100%"><i class="fa fa-check-circle-o"></i>Confirm</button>
                                       </td>
                                       <td>
                                           <label id="lbApprove">
                                               -<br />
                                               -</label></td>
                                       <td>
                                           <label id="lbAccept">
                                               -<br />
                                               -</label></td>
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
