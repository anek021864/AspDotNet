<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="DebugFinish.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.DebugFinish" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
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
    <script>
        function seemore(stockId, promisedDate, debugPlan, jigName) {
            var arrPromisedDate = promisedDate.split(" ");
            $("#txtPlanDebug").val(debugPlan);
            $("#lbName").text(sessionStorage.Welcome + ">>>  " + sessionStorage.BrandID.toUpperCase() + "  " + sessionStorage.Position.toUpperCase());
            $("#txtPromidesDate").val(arrPromisedDate[0]);
            $("#lbJigName").text(jigName);
            $("#lbStockID").text(stockId);
            $("#staticBackdrop").modal();

        }
        function bindData() {
            var result = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            $.ajax({
                type: "POST",
                url: URLAPI + "Incoming/GetDataDebugFinish", // URL ของ API endpoint ที่ต้องการเรียกใช้
                // data: JSON.stringify(data), // ส่งข้อมูลแบบ JSON
                contentType: "application/json; charset=utf-8", // ระบุ content type
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    var CountNo = 1;

                    tbOnprocessMaking = $('#tbOnprocessMaking').DataTable({
                        responsive: true,
                        orderable: false,
                        destroy: true,
                        autoWidth: false,
                        deferRender: true,
                        stateSave: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'OnProcess-list',

                        }],
                        data: response,
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.stockId;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.jigName;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.rev;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.rank;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.status;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    var str = row.promisedDate;
                                    if (str != null) {
                                        var arrPromisedDate = str.split(" ");
                                        return arrPromisedDate[0];
                                    }
                                    else {
                                        return "";
                                    }

                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    if (row.responsBy == null) {
                                        return row.userOrder;
                                    }
                                    else {

                                        return row.responseBy;
                                    }
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return row.receiveBy;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {


                                    return row.receiveDate;

                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.stockId + '"' + "," + '"' + row.promisedDate + '"' + "," + '"' + row.debugPlan + '"' + "," + '"' + row.jigName + '"' + ");'   ><i class='fa fa-arrow-right'></i> Click </button>";
                                }
                            },
                        ]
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

            var tbOnprocessMaking = $('#tbOnprocessMaking').DataTable();
            tbOnprocessMaking.state.clear();

            $("#txtActualDebug").datetimepicker({ format: 'D/M/YYYY' });
            bindData();

            $('body').on('click', '#btnDebuged', function () {

                if ($("#txtActualDebug").val() == "") {
                    $("#txtActualDebug").focus()
                    alert("Please input actual debug !");
                    return false;
                }
                if ($("#txtTimeDebug").val() == "") {
                    $("#txtTimeDebug").focus()
                    alert("Please input time debug !");
                    return false;
                }
                if (!confirm("Are you sure ?")) {
                    return false;
                }
                var data = {
                    StockId: $("#lbStockID").text(),
                    StatusStock: "Debuged",
                    MemberDebuging: sessionStorage.Empno,
                    DateDebuging: moment().format('M/D/YYYY'),
                    DebugActual: $("#txtActualDebug").val(),
                    DebugTime: $("#txtTimeDebug").val(),
                };
                // console.log(data);
                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                //URLAPI = "http://localhost:5246/";
                fetch(URLAPI + 'Incoming/DebugFinish', {
                    method: 'POST', // ระบุ Method เป็น POST
                    headers: {
                        'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                    },
                    body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
                })
                    .then(response => {
                        if (!response.ok) {
                            throw new Error(`HTTP error! status: ${response.status}`);
                        }
                        return response.json();
                    })
                    .then(data => {
                        swal.fire({
                            title: "System notification message",
                            text: "Receive jig/tool/mc successfully",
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

                                bindData();
                                CountDebugFinish(); // ฟังก์ชันนี้อยู่ Master page
                                $("#staticBackdrop").modal('toggle');
                            }
                        });
                        console.log('สร้างโพสต์ใหม่สำเร็จ:', data);
                    })
                    .catch(error => {
                        console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                    });


            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><b class="fa fa-clock-o"></b><b>Debug Finish list </b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <table id="tbOnprocessMaking" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
        <thead>
            <tr>
                <th style="width: 3%"></th>
                <th style="width: 12%">Label ID</th>
                <th style="width: 25%">Jig Name</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Status</th>
                <th>Promised date</th>
                <th>Response by</th>
                <th>Receive by</th>
                <th>Receive date</th>
                <th></th>
            </tr>
            <tr>
                <th style="width: 3%"></th>
                <th>Label ID</th>
                <th>Jig Name</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Status</th>
                <th>Promised date</th>
                <th>Response by</th>
                <th>Receive by</th>
                <th>Receive date</th>
                <th></th>
            </tr>
        </thead>
    </table>

    <modal id="staticBackdrop" class="modal fade bd-example-modal-lg" data-backdrop="static" data-keyboard="false" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="staticBackdropLabel">Please input data !</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="form-group">
                                <label id="lbName" style="font-size: 20px" class="col-md-12 text-lg-left">MR. ANEK KANSANTHIA   J1 TECHNICIAN</label>
                            </div>
                            <br />
                            <br />
                            <div class="form-group">
                                <label id="lbStockID" style="font-size: 15px" class="col-md-12 text-lg-left">QC53885A02-23</label>

                            </div>
                            <div class="form-group">
                                <label id="lbJigName" style="font-size: 15px" class="col-md-12 text-lg-left">D93 PF UPPER GUIDE UNIT ASSY JIG	</label>

                            </div>
                            <br />
                            <br />
                            <br />
                            <br />
                            <div class="form-group " style="display:none">
                                <label style="font-size: 15px" class="col-md-12">Promised date : </label>
                                <div class="col-md-12 inputGroupContainer">
                                    <div class="input-group">
                                        <span class="input-group-addon"><i class="fa fa-calendar-o"></i></span>
                                        <input id="txtPromidesDate" type="text" class="form-control" style="width: 50%" readonly>
                                    </div>
                                </div>
                            </div>

                            <div class="form-group">
                                <label style="font-size: 15px" class="col-md-12">Plan debug finish : </label>
                                <div class="col-md-12 inputGroupContainer">
                                    <div class="input-group">
                                        <span class="input-group-addon"><i class="fa fa-calendar-o"></i></span>
                                        <input id="txtPlanDebug" type="text" class="form-control"  style="width: 50%" readonly>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label style="font-size: 15px" class="col-md-12">Actual debug finish : </label>
                                <div class="col-md-12 inputGroupContainer">
                                    <div class="input-group">
                                        <span class="input-group-addon"><i class="fa fa-calendar-o"></i></span>
                                        <input id="txtActualDebug" type="text" class="form-control" style="width: 50%" >
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label style="font-size: 15px" class="col-md-12">Time debug (Minute) : </label>
                                <div class="col-md-12 inputGroupContainer">
                                    <div class="input-group">
                                        <span class="input-group-addon"><i class="fa fa-clock-o"></i></span>
                                        <input id="txtTimeDebug" type="number" class="form-control" style="width: 50%" >
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
                <div class="modal-footer">
                    <button id="btnDebuged" type="button" class="btn btn-primary"><i class="fa fa-check-circle-o"></i> Debug Finish</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </modal>
</asp:Content>
