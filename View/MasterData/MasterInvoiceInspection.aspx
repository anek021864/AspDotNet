<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterInvoiceInspection.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterInvoiceInspection" %>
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
    <link href="../../css/Popup.css" rel="stylesheet" />
    
    <script>
        async function handleInvoiceFileSelection(event) {
            // event.target คือองค์ประกอบ input type="file"
            const fileInput = event.target;
            const outputArea = document.getElementById('base64Output');
            const fileNameDisplay = document.getElementById('fileNameDisplay');
            const message = document.getElementById('message');

            //outputArea.value = '';
            //message.textContent = '';

            if (fileInput.files.length === 0) {
                fileNameDisplay.textContent = 'ยังไม่ได้เลือกไฟล์';
                return;
            }

            const file = fileInput.files[0];
            //  fileNameDisplay.textContent = `กำลังแปลง: ${file.name} (Size: ${file.size} bytes)...`;

            try {
                // แปลงไฟล์เป็น Base64
                const base64Data = await fileToBase64(file);

                const payload = {
                    zipData: base64Data,
                    fileName: "1222"
                };


                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                //URLAPI = "http://localhost:5246/";
                try {
                    const res2 = await fetch(URLAPI + 'PR/UploadZipInvoiceFile', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        // ส่ง credential เพื่อแลก token
                        body: JSON.stringify(payload),
                    });

                    const result = await res2.json();

                    if (res2.ok) {
                        bindData();
                        alert(`Success`);
                        const fileInput = document.getElementById('InvoiceFileSelection');
                        fileInput.value = '';
                    }
                    else {
                        // กรณี error (HTTP 400)
                        console.error('เกิดข้อผิดพลาดจาก API ' + URLAPI + 'PR/UpdateStatusLoadSending/' + type + ': ', result.exception, result.innerException);
                        //alert(`ข้อผิดพลาด: ${result.exception}\n${result.exception}`);
                        return;
                    }


                }
                catch (error) {
                    console.error('ข้อผิดพลาดในการเชื่อมต่อ:', error.message);
                    alert('ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้');
                }

            } catch (error) {
                console.error('Error during conversion:', error);
                message.textContent = `เกิดข้อผิดพลาดในการแปลงไฟล์: ${error.message} ❌`;
            }
        }

        async function handleInspectionFileSelection(event) {
            // event.target คือองค์ประกอบ input type="file"
            const fileInput = event.target;
            const outputArea = document.getElementById('base64Output');
            const fileNameDisplay = document.getElementById('fileNameDisplay');
            const message = document.getElementById('message');

            if (fileInput.files.length === 0) {
                fileNameDisplay.textContent = 'ยังไม่ได้เลือกไฟล์';
                return;
            }

            const file = fileInput.files[0];

            try {
                // แปลงไฟล์เป็น Base64
                const base64Data = await fileToBase64(file);

                const payload = {
                    zipData: base64Data,
                    fileName: "1222"
                };

                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                     //URLAPI = "http://localhost:5246/";
                     try {
                         const res2 = await fetch(URLAPI + 'PR/UploadZipInspectionFile', {
                             method: 'POST',
                             headers: { 'Content-Type': 'application/json' },
                             // ส่ง credential เพื่อแลก token
                             body: JSON.stringify(payload),
                         });

                         const result = await res2.json();

                         if (res2.ok) {
                             bindData();
                             alert(`Success`);
                             const fileInput = document.getElementById('InspectionFileSelection');
                             fileInput.value = '';
                         }
                         else {
                             // กรณี error (HTTP 400)
                             console.error('เกิดข้อผิดพลาดจาก API ' + URLAPI + 'PR/UploadZipInspectionFile/: ', result.exception, result.innerException);
                             //alert(`ข้อผิดพลาด: ${result.exception}\n${result.exception}`);
                             return;
                         }


                     }
                     catch (error) {
                         console.error('ข้อผิดพลาดในการเชื่อมต่อ:', error.message);
                         alert('ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้');
                     }

                 } catch (error) {
                     console.error('Error during conversion:', error);
                     message.textContent = `เกิดข้อผิดพลาดในการแปลงไฟล์: ${error.message} ❌`;
                 }
        }

        async function handleExcelInvoiceFileSelection(event) {
            // event.target คือองค์ประกอบ input type="file"
            const fileInput = event.target;


            const file = fileInput.files[0];
            //  fileNameDisplay.textContent = `กำลังแปลง: ${file.name} (Size: ${file.size} bytes)...`;

            try {
                // แปลงไฟล์เป็น Base64
                const base64Data = await fileToBase64(file);

              


                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                    //URLAPI = "http://localhost:5246/";
                    try {
                        const res2 = await fetch(URLAPI + 'PR/UpdateDataInvoiceByExcel', {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/json' },
                            // ส่ง credential เพื่อแลก token
                            body: JSON.stringify(base64Data),
                        });

                        const result = await res2.json();

                        if (res2.ok) {
                            bindData();
                            alert(`${result.actual}/${result.target}  Success `);
                            const fileInput = document.getElementById('ExcelInvoiceFileSelection');
                            fileInput.value = '';
                            
                        }
                        else {
                            // กรณี error (HTTP 400)
                            console.error('เกิดข้อผิดพลาดจาก API ' + URLAPI + 'PR/UpdateDataInvoiceByExcel : ', result.exception, result.innerException);
                            //alert(`ข้อผิดพลาด: ${result.exception}\n${result.exception}`);
                            return;
                        }


                    }
                    catch (error) {
                        console.error('ข้อผิดพลาดในการเชื่อมต่อ:', error.message);
                        alert('ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้');
                    }

                } catch (error) {
                    console.error('Error during conversion:', error);
                    message.textContent = `เกิดข้อผิดพลาดในการแปลงไฟล์: ${error.message} ❌`;
                }
            }

        async function bindData() {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
           // URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            const res1 = await fetch(URLAPI + 'PR/GetDataInvoice',
                {
                    method: 'GET',
                });


            if (!res1.ok) {
                
                throw new Error(`API#1 failed: ${res1.status} ${res1.statusText}`);
            }

            const dataJson = await res1.json();
            $(':loading').loading('stop');
            var table = $('#tbInvoice').DataTable({
                responsive: true,
                destroy: true,
                stateSave: true,
                autoWidth: false,
                "pageLength": 50,
                dom:
                    "<'row'<'col-sm-6'l><'col-sm-5'><'col-sm-1'B>>" +
                    "<'row'<'col-sm-12'tr>>" +
                    "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                buttons: [{
                    extend: 'excelHtml5',
                    title: 'list',

                }],
                 
                data: dataJson,
                columns: [
                    {
                        "data": "id",
                        render: function (data, type, row, meta) {
                            return meta.row + meta.settings._iDisplayStart + 1;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.po;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.pr;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {


                            if (row.invoiceNo == "Wait") {
                                return "❌";
                            }
                            else if (row.fileInvoice == null) {
                                return `❌`;
                            }
                            else {
                                return row.invoiceNo;
                            }
                           
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.eta;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.supplierName;
                        }
                    },
                    {
                        "data": function (row, type, val, meta) {

                            if (row.fileInvoice == "NoFile") {
                                return `❌ ไม่มีไฟล์`;
                            }
                            else if (row.fileInvoice == null)
                            {
                                return `❌ ไม่มีไฟล์`;
                            }
                            else {
                               
                                return `<a href = '#'  onclick='DownloadFileInvoice("${row.fileInvoice}");'>✅ มีไฟล์</a>`;

                                
                            }
                            
                        }
                    },
                    {
                        "data": function (row, type, val, meta) {
                            if (row.fileInspection == "NoFile") {
                                return "❌ ไม่มีไฟล์";
                            }
                            else if (row.fileInspection == null) {
                                return "❌ ไม่มีไฟล์";
                            }
                            else {
                                return `<a href = '#'  onclick='DownloadFileInspection("${row.fileInspection}");'>✅ มีไฟล์</a>`;
                            }
                        }
                    },
                    

                    {

                        "data": function (row, type, val, meta) {
                            return `<button type='button' class='btn btn-primary btn-xs' 
            onclick='InputInvoiceNo("${row.po}");'>
            <i class='fa fa-cloud-download'></i> Input
        </button>`;
                            
                        }
                    },
                ],

                initComplete: function () {
                    var api = this.api();

                    // เลือก TH ในแถวที่สองของ HEAD (แถวที่ใช้สำหรับ Filter)
                    $('#tbInvoice thead tr:eq(0) th').each(function (i) {
                        var column = api.column(i);

                        // 1. ดึง title จากแถวแรก (tr:eq(0)) มาใช้เป็น placeholder
                        var title = $('#tbInvoice thead tr:eq(0) th').eq(i).text();

                        // ข้ามคอลัมน์ที่ไม่ต้องการให้ค้นหา (คอลัมน์ # และคอลัมน์สุดท้ายที่เป็นปุ่ม)
                        if (i === api.columns().count() - 1 || i === 0) {
                            return;
                        }

                        // 2. สร้าง input ใน TH ของแถวที่ 2
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        // 3. กู้คืนค่าค้นหาจาก State Save
                        var savedSearch = column.search();
                        if (savedSearch) {
                            $('input', this).val(savedSearch);
                        }

                        // 4. ผูกเหตุการณ์ keyup/change เพื่อค้นหา
                        $('input', this).on('keyup change clear', function () {
                            if (column.search() !== this.value) {
                                column.search(this.value).draw();
                            }
                        });
                    });
                }
            });
            //$('#tbInvoice thead tr:eq(0) th').each(function (i) {
            //    var title = $(this).text();
            //    $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

            //    $('input', this).on('keyup change', function () {
            //        if (table.column(i).search() !== this.value) {
            //            table
            //                .column(i)
            //                .search(this.value)
            //                .draw();
            //        }
            //    });
            //});




          
        }

        function fileToBase64(file) {
            return new Promise((resolve, reject) => {
                const reader = new FileReader();
                // reader.readAsDataURL() จะให้ผลลัพธ์เป็น "data:mime/type;base64,xxxxxxxx..."
                reader.readAsDataURL(file);

                reader.onload = () => {
                    // เราตัดส่วนหัว "data:mime/type;base64," ออก เพื่อให้เหลือแค่ Base64 String
                    const base64String = reader.result.split(',')[1];
                    resolve(base64String);
                };
                reader.onerror = error => reject(error);
            });
        }

        async function InputInvoiceNo(PoNo) {

            let invoiceNumber = prompt("Input invoice number!")
            if (invoiceNumber == null) {
                return false;
            }


            const payload = {
                zipData: "",
                fileName: "",
                invoiceNo: invoiceNumber,
                po: PoNo

            };

            var listData = [];
            listData.push(payload);
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            try {
                const res2 = await fetch(URLAPI + 'PR/UpdateDataInvoice', {
                    method: 'PUT',
                    headers: { 'Content-Type': 'application/json' },
                    // ส่ง credential เพื่อแลก token
                    body: JSON.stringify(listData),
                });

                //const result = await res2.json();

                if (res2.ok) {
                    bindData();
                    alert(`Success`);
                }


            }
            catch (error) {
                console.error('ข้อผิดพลาดในการเชื่อมต่อ:', error.message);
                alert('ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้');
            }



          

            
        }

        async function DownloadFileInvoice(fileName) {

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
           // URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            const res1 = await fetch(URLAPI + 'PR/DownloadFileInvoice/' + fileName ,
                {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                });
            if (!res1.ok) {
                alert(`File not found!`);
                $(':loading').loading('stop');
                throw new Error(`API#1 failed: ${res1.status} ${res1.statusText}`);
            }

            const blob = await res1.blob();

            const url = window.URL.createObjectURL(blob);

            // สร้าง element สำหรับลิงก์ดาวน์โหลด
            const downloadLink = document.createElement('a');
            downloadLink.href = url;
            downloadLink.download = fileName; // ชื่อไฟล์ที่ต้องการดาวน์โหลด
            document.body.appendChild(downloadLink);

            // คลิกที่ลิงก์เพื่อดาวน์โหลดไฟล์
            downloadLink.click();

            // ลบ element ลิงก์ดาวน์โหลดออกจาก DOM
            document.body.removeChild(downloadLink);

            // ลบ URL object ออกจากหน่วยความจำ
            window.URL.revokeObjectURL(url);
            $(':loading').loading('stop');
        }

        async function DownloadFileInspection(fileName) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            // URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            const res1 = await fetch(URLAPI + 'PR/DownloadFileInspection/' + fileName,
                {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                });


            if (!res1.ok) {
                alert(`File not found!`);
                $(':loading').loading('stop');
                throw new Error(`API#1 failed: ${res1.status} ${res1.statusText}`);
            }

            const blob = await res1.blob();

            const url = window.URL.createObjectURL(blob);

            // สร้าง element สำหรับลิงก์ดาวน์โหลด
            const downloadLink = document.createElement('a');
            downloadLink.href = url;
            downloadLink.download = fileName; // ชื่อไฟล์ที่ต้องการดาวน์โหลด
            document.body.appendChild(downloadLink);

            // คลิกที่ลิงก์เพื่อดาวน์โหลดไฟล์
            downloadLink.click();

            // ลบ element ลิงก์ดาวน์โหลดออกจาก DOM
            document.body.removeChild(downloadLink);

            // ลบ URL object ออกจากหน่วยความจำ
            window.URL.revokeObjectURL(url);
            $(':loading').loading('stop');
        }
        function loadFormat() {

        }
        $(document).ready(function () {


            var table = $('#tbInvoice').DataTable();
            table.state.clear();

            bindData();
        });
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central">
        <i class="glyphicon glyphicon-send"></i>System : Invoice & Inspection<i class="glyphicon glyphicon-send"></i>
    </div>
     <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

    <div class="row" style="margin-bottom:20px;margin-top:30px">
        <div class="col-md-4"><label>Upload Inspection file</label> <input type="file" id="InspectionFileSelection" class="btn btn-default"  onchange="handleInspectionFileSelection(event)" accept=".zip" /></div>
        <div class="col-md-4"><label>Upload Invoice file</label>  <input type="file" id="InvoiceFileSelection" class="btn btn-default" onchange="handleInvoiceFileSelection(event)" accept=".zip"></div>
        <div class="col-md-4"><label>Import data invoice | <a href="../../content/FileTemplete/FormatInputInvoiceNumber.xlsx" onclick=""><i class="fa fa-download"></i> Download format </a></label>  <input id="ExcelInvoiceFileSelection" type="file" class="btn btn-default" onchange="handleExcelInvoiceFileSelection(event)" accept=".xlsx"></div>
    </div>

    <div class="row">
        <div class="col-md-12">
            <table id="tbInvoice" class="table table-bordered" style="font-size:13px">
                <thead>
                    <tr>
                        <th style="width:3%">#</th>
                        <th>PO Number</th>
                        <th>PR Number</th>
                        <th>Invoice Number</th>
                        <th>ETA</th>
                        <th>Supplier</th>
                        <th style="width:15%">File Invoice</th>
                        <th style="width:15%">File Inspection</th>
                        <th style="width:5%"></th>
                    </tr>
                    <tr>
                        <th>#</th>
                        <th>PO Number</th>
                        <th>PR Number</th>
                        <th>Invoice Number</th>
                        <th>ETA</th>
                        <th>Supplier</th>
                        <th>File Invoice</th>
                        <th>File Inspection</th>
                        <th></th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</asp:Content>
