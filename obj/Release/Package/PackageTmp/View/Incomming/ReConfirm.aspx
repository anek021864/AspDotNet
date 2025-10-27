<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReConfirm.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.ReConfirm" %>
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

    <script src="../../dist/pdf-lib/pdf-lib.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.worker.min.js"></script>

    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script>
      async  function seemore(stockId,orderId) {
          $('#modalVerificationSheet').loading({
              theme: 'dark',
              message: 'Please wait ...',
              start: true
          });
            var data = {
                StockId: stockId,
                OrderId: orderId,
                FileName: "",
                CurrentStatus: "1",
                CreateBy: sessionStorage.Empno,
                ApproveNext: "",

          };
          $("#hidenStockId").val(stockId);
          $("#hidenOrderId").val(orderId);
          
          
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
          await  fetch(URLAPI + 'Incoming/GetCoverVerification', {
                method: 'POST', // ระบุ Method เป็น POST
                headers: {
                    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                },
                body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
            })
                .then(response => response.blob()) // แปลง response เป็น blob
                .then(blob => {
                    //  var url = "../../content/FileDrawing/" + $("#hdDrawingName").val();

                    
                    const url = window.URL.createObjectURL(blob);
                    loadPdfShow(url).then((doc) => {
                        //pdfDoc = doc;
                        //return saveAndRender(pdfDoc, "1");
                    })
                    $("#modalVerificationSheet").modal();
                    // console.log(data.fileName);
                })
                .catch(error => {
                    console.error('AttachJigVerificationSheet :', error);
                    $(':loading').loading('stop');
                });
               
        }
        function bindData() {

            var data = {
                "controlNumber": "2",
                "createBy": sessionStorage.Empno,
                "currentStaus": "100",

            };

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
               //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'Incoming/GetDataWaitJudement', {
                   method: 'POST', // ระบุ Method เป็น POST
                   headers: {
                       'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                   },
                  // body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
               })
                   .then(response => {
                       if (!response.ok) {
                           throw new Error(`HTTP error! status: ${response.status}`);
                       }
                       return response.json();
                   })
                   .then(dataJson => {
                       var tbReconfirm = $('#tbReconfirm').DataTable({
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
                           data: dataJson,
                           columns: [
                               {

                                   "data": null, // ใช้ null ถ้าคอลัมน์นี้ไม่ได้ผูกกับ data field โดยตรง
                                   render: function (data, type, row, meta) {
                                       return meta.row + meta.settings._iDisplayStart + 1;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return row.stockId;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return row.jigName;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return row.rev;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return row.rank;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return row.status;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return row.model;
                                   }
                               },
                               { 
                                   "data": function (row, type, val, meta) {
                                       return row.useWc;
                                   }
                               },
                               { 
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
                                   "data": function (row, type, val, meta) {
                                       return row.receiveBy;
                                   }
                               },
                               { 
                                   "data": function (row, type, val, meta) { 
                                       return row.receiveDate; 
                                   }
                               },
                               { 
                                   "data": function (row, type, val, meta) { 
                                       return row.promisedDate;
                                   }
                               },
                               {
                                   "data": function (row, type, val, meta) {
                                       return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.stockId + '"' + "," + '"' + row.orderId + '"' + ");'   ><i class='fa fa-arrow-right'></i> Click </button>";
                                   }
                               },
                               
                           ]
                       });
                       $('#tbReconfirm thead tr:eq(0) th').each(function (i) {
                           var title = $(this).text();
                           $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                           $('input', this).on('keyup change', function () {
                               if (tbWaitCheck.column(i).search() !== this.value) {
                                   tbWaitCheck
                                       .column(i)
                                       .search(this.value)
                                       .draw();
                                   Search[i] = this.value;
                               }
                           });
                       });
                       console.log('สร้างโพสต์ใหม่สำเร็จ:', data);
                   })
                   .catch(error => {
                       console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                   });
        }
        async function checkVerificationSheet() {
            var data = {
                StockId: $("#hidenStockId").val(),
                OrderId: $("#hidenOrderId").val(),
                CurrentStatus: "2",
                CreateBy: sessionStorage.Empno,
                ApproveDate: "",
                ApproveNext: "",
            };

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
           await fetch(URLAPI + 'Incoming/ReComfirmVerificationSheet', {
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
                .then(dataJson => {
                    swal.fire({
                        title: "System notification message",
                        text: "successfully",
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
                            $("#modalVerificationSheet").modal('toggle');
                        }
                    });

                })
                .catch(error => {
                    console.error('ReComfirmComfirmationSheet :', error);
                });
        }
        async function returnVerificationSheet(remark) {
            var data = {
                StockId: $("#hidenStockId").val(),
                OrderId: $("#hidenOrderId").val(),
                StatusId: "100",
                ApproveBy: sessionStorage.Empno,
                ApproveDate: "",
                Remark: remark,
            };
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            await fetch(URLAPI + 'Incoming/ReturnVerificationSheet', {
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
                .then(dataJson => {
                    swal.fire({
                        title: "System notification message",
                        text: "successfully",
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
                        }
                    });

                })
                .catch(error => {
                    console.error('ReturnVerificationSheet :', error);
                });
        }
        $(document).ready(function () {

            bindData();

            $('body').on('click', '#btnConfirm', function () {
                if (!confirm("Are you sure ?")) {
                    return false;
                }
                $('#modalVerificationSheet').loading({
                    theme: 'dark',
                    message: 'Please wait ...',
                    start: true
                });
                checkVerificationSheet();
                $(':loading').loading('stop');
               //console.log($("#hidenStockId").val());
               //console.log($("#hidenOrderId").val());
            });
            $('body').on('click', '#btnReturn', function () {
                $("#modalVerificationSheet").modal('toggle');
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
                    input: "text",
                    text: "Please input reason to return.",
                    icon: "warning",
                    showCancelButton: true,
                    confirmButtonText: "Yes, Return",
                    cancelButtonText: "No, Close",

                    reverseButtons: false
                }).then((result) => {
                    if (result.isConfirmed) {
                        if (result.value == "") {
                            alert("Please input reason !");
                            return false;
                        } 
                        returnVerificationSheet(result.value);

                    } else if (result.dismiss === Swal.DismissReason.cancel) {
                        $("#modalVerificationSheet").modal();
                    }
                });
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><b class="fa fa-clock-o"></b><b> Re-Confirm document list </b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <table id="tbReconfirm" class="table table-bordered table-hover" style="width: 100%; font-size: 13px; margin-top: 20px">
        <thead>
            <tr>
                <th style="width: 3%"></th>
                <th style="width: 12%">Label ID</th>
                <th style="width: 25%">Jig Name</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Status</th>
                <th style="width: 10%">Model</th>
                <th>Use</th>
                <th>Response by</th>
                <th>Receive by</th>
                <th>Receive date</th>
                <th>Promised date</th>
                <th></th>
            </tr>
            <tr>
                <th style="width: 3%"></th>
                <th style="width: 12%">Label ID</th>
                <th style="width: 25%">Jig Name</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Status</th>
                <th style="width: 10%">Model</th>
                <th>Use</th>
                <th>Response by</th>
                <th>Receive by</th>
                <th>Receive date</th>
                <th>Promised date</th>
                <th></th>
            </tr>
        </thead>
    </table>

    <modal id="modalVerificationSheet" tabindex="-1" class="modal fade bd-example-modal-lg" data-bs-focus="false">
        <div class="modal-dialog modal-lg" style="width: 95%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div style="border-style: solid; border-color: #000000; padding: 10px 10px 10px 10px">
                        <div class="col-md-12" style="text-align: center">
                            <label style="font-size: 25px">JIG VERIFICATION SHEET MECHANIC & ELECTRIC JIG PDE-047 </label>
                        </div>

                        <div class="modal-header fixed-header">
                            <%-- <h5 class="modal-title" id="staticBackdropLabel">Modal title</h5>--%>
                        

                            <div class="col-12">
                                <div style="display: inline-block;">
                                    <button id="first" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-left">1</i></button>
                                    <button id="prev" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-double-left"></i></button>
                                    <button id="next" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-double-right"></i></button>

                                    &nbsp; &nbsp;
                                    <span>Page: <span id="page_num"></span>/ <span id="page_count"></span></span>

                                    <select id="selZoom" class="btn btn-default">
                                        <option value="1">50%</option>
                                        <option selected value="1.5">100%</option>
                                        <option value="2">125%</option>
                                        <option value="3">150%</option>
                                    </select>

                                    <input type="hidden" id="hidenStockId"/>
                                    <input type="hidden" id="hidenOrderId"/>

                                 <%--   <select id="selMode" class="btn btn-warning">
                                        <option value="0">Signature</option>
                                        <option value="1">Comment</option>

                                    </select>--%>
                                    <button id="btnExport" type="button" class="btn btn-default" onclick="ExportPDF();"><i class="fa fa-file-pdf-o"></i>Export</button>



<%--                                    <img style="cursor: pointer" id="im-sm" src="../../content/FilePicture/original-stamp.png" width="40" height="40" alt="Click me!" onclick="imSmall()" />
                                    <img style="cursor: pointer" id="im-md" src="../../content/FilePicture/original-stamp.png" width="60" height="60" alt="Click me!" onclick="imMid()" />
                                    <img style="cursor: pointer" id="im-big" src="../../content/FilePicture/original-stamp.png" width="100" height="100" alt="Click me!" onclick="imBig()" />--%>


                                </div>
                            </div>


                           <%-- <div class="form-group">
                                <label for="favcolor">Select your favorite color:</label>
                                <input type="color" onchange="printColor(event)" value="#000000">

                                <label>Font size:</label>
                                <select id="selFontSize" class="btn btn-default">
                                    <option value="7">7</option>
                                    <option value="10">10</option>
                                    <option value="12">12</option>
                                    <option value="14">13</option>
                                    <option value="16">16</option>
                                </select>
                            </div>



                            <textarea type="text" id="txtCommentFile" class="form-control" style="width: 40%" placeholder="Comment"></textarea>--%>

                        </div>
                        <div class="modal-body" style="margin-top: 10px">
                            <canvas id="myCanvas" style="border: solid; border-block-color: #000000; cursor: crosshair"></canvas>
                        </div>
                        <div class="modal-footer">
                            <button type="button" id="btnReturn" class="btn btn-default btn-lg" ><i class="fa fa-rotate-right"></i> Return</button>
                            <button id="btnConfirm" type="button" class="btn btn-primary btn-lg"><i class="fa fa-save"></i> Confirmed</button>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </modal>
    <script src="../../js/ReconfirmConfirmationSheet/re-confirm.js"></script>
</asp:Content>

