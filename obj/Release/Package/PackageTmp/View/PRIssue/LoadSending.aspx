<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="LoadSending.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.LoadSending" %>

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
    <link href="../../vendor/loading-bar/loading-bar.css" rel="stylesheet" />
    <script src="../../vendor/loading-bar/loading-bar.js"></script>
    <script type="text/javascript" charset="utf-8">
        function ComfirmFile___(OrderID) {
            //var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
            // if (r == true) {
            var tempData = {};

            $.ajax({
                type: "POST",
                url: "LoadSending.aspx/exportConfirm",
                //    data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {


                },
                success: function (response) {
                    var _data = response.d;
                    if (_data == "True") {
                        bindDataAfter();

                    }
                    else {
                        toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
                            "closeButton": false,
                            "debug": false,
                            "newestOnTop": false,
                            "progressBar": true,
                            "positionClass": "toast-top-left",
                            "preventDuplicates": false,
                            "onclick": null,
                            "showDuration": "300",
                            "hideDuration": "1000",
                            "timeOut": "3000",
                            "extendedTimeOut": "1000",
                            "showEasing": "swing",
                            "hideEasing": "linear",
                            "showMethod": "fadeIn",
                            "hideMethod": "fadeOut"

                        });
                    }


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    alert(errorThrown);
                    $(':loading').loading('stop');

                    // $("#modalMsgLoading").modal('toggle');
                }

            });
        }
        function ExportSending(OrderID, PRNumber) {
            var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
            if (r == true) {
                var tempData = {};

                $.ajax({
                    type: "POST",
                    url: "LoadSending.aspx/exportSendingEpplus",
                    data: '{OrderID: "' + OrderID + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    beforeSend: function () {
                        $('body ').loading({
                            theme: 'dark',
                            message: 'Please wait...',
                            start: true
                        });
                    },
                    success: function (response) {
                        var _data = response.d;

                        if (_data == "True") {
                            if (PRNumber == "null") {
                                window.open("/content/TempFile/" + OrderID + ".xlsx");
                            }
                            else {
                                PRNumber = PRNumber.replace(/\//g, "_");
                                window.open("/content/TempFile/" + PRNumber + ".xlsx");
                            }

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
                                text: "คุณได้รับเอกสาร Sending แล้ว ใช่หรือไม่",
                                icon: "warning",
                                showCancelButton: true,
                                confirmButtonText: "ใช่, ได้รับแล้ว",
                                cancelButtonText: "ไม่, ยังไม่ได้รับ",

                                reverseButtons: false
                            }).then((result) => {
                                if (result.isConfirmed) {
                                    ComfirmFile(OrderID);
                                } else if (result.dismiss === Swal.DismissReason.cancel) {
                                    //swalWithBootstrapButtons.fire({
                                    //    title: "Cancelled",
                                    //    text: "Your imaginary file is safe :)",
                                    //    icon: "error"
                                    //});
                                }
                            });

                        }
                        else {
                            //toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
                            //    "closeButton": false,
                            //    "debug": false,
                            //    "newestOnTop": false,
                            //    "progressBar": true,
                            //    "positionClass": "toast-top-left",
                            //    "preventDuplicates": false,
                            //    "onclick": null,
                            //    "showDuration": "300",
                            //    "hideDuration": "1000",
                            //    "timeOut": "3000",
                            //    "extendedTimeOut": "1000",
                            //    "showEasing": "swing",
                            //    "hideEasing": "linear",
                            //    "showMethod": "fadeIn",
                            //    "hideMethod": "fadeOut"

                            //});

                            alert(_data);
                        }

                        $(':loading').loading('stop');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                        $(':loading').loading('stop');
                    }

                });
            }
        }

        async function bindDataSendingImprove() {
            var currencyActual = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'PR/GetDataSending/Improve1', {
                method: 'GET', // ระบุ Method เป็น POST
                //headers: {
                //    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                //},
                // body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
            }).then(response => {
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }
                return response.json();
            }).then(dataJson => {

                $("#lbCountImprove").text(dataJson.length);
                var tbSendingImprove = $('#tbSendingImprove').DataTable({
                    responsive: true,
                    orderable: false,
                    destroy: true,
                    autoWidth: false,
                    deferRender: true,
                    stateSave: true,
                    dom:
                        "<'row'<'col-sm-4'><'col-sm-2'><'col-sm-2'><'col-sm-4'>>" +
                        "<'row'<'col-sm-12'tr>>" +
                        "<'row'<'col-sm-6'><'col-sm-6'>>",
                    buttons: [{
                        extend: 'excelHtml5',
                        title: 'OnProcess-list',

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
                                return row.jigCode;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.jigName;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.prnumber;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.modifyfix;
                            }
                        },

                        {
                            "data": function (row, type, val, meta) {
                                return row.qty;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.actucPrice + " " + row.currencyActual;
                            }
                        },
                        {
                            "data": function (row, type, val, meta) {
                                if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                    return "<button type='button' class='btn btn-primary btn-sm'  onclick='downloadSending(" + '"' + row.orderId + '"' + "," + '"' + "Improve1" + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                }
                                else {
                                    return "";
                                }
                            }
                        },


                    ]
                });

                $('#tbSendingImprove thead tr:eq(0) th').each(function (i) {
                    var title = $(this).text();
                    $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                    $('input', this).on('keyup change', function () {
                        if (tbSendingImprove.column(i).search() !== this.value) {
                            tbSendingImprove
                                .column(i)
                                .search(this.value)
                                .draw();
                        }
                    });
                });
            }).catch(error => {
                console.error('There was a problem with the fetch operation:', error);
            });
        }

        async function bindDataSendingImproveSpare() {
            var currencyActual = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'PR/GetDataSending/Improve2', {
                method: 'GET', // ระบุ Method เป็น POST
                //headers: {
                //    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                //},
                // body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
            }).then(response => {
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }
                return response.json();
            }).then(dataJson => {
                $("#lbCountImproveSpare").text(dataJson.length);
                var tbSendingImprove = $('#tbSendingImproveSpare').DataTable({
                    responsive: true,
                    orderable: false,
                    destroy: true,
                    autoWidth: false,
                    deferRender: true,
                    stateSave: true,
                    dom:
                        "<'row'<'col-sm-4'><'col-sm-2'><'col-sm-2'><'col-sm-4'>>" +
                        "<'row'<'col-sm-12'tr>>" +
                        "<'row'<'col-sm-6'><'col-sm-6'>>",
                    buttons: [{
                        extend: 'excelHtml5',
                        title: 'OnProcess-list',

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
                                return row.modifyfix;
                            }
                        },
                        {
                            "data": function (row, type, val, meta) {
                                return row.qty;
                            }
                        },
                        {
                            "data": function (row, type, val, meta) {
                                if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                    return "<button type='button' class='btn btn-primary btn-sm'  onclick='downloadSending(" + '"' + row.modifyfix + '"' + "," + '"' + "Improve" + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                }
                                else {
                                    return "";
                                }
                            }
                        },


                    ]
                });

                $('#tbSendingImproveSpare thead tr:eq(0) th').each(function (i) {
                    var title = $(this).text();
                    $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                    $('input', this).on('keyup change', function () {
                        if (tbSendingImprove.column(i).search() !== this.value) {
                            tbSendingImprove
                                .column(i)
                                .search(this.value)
                                .draw();
                        }
                    });
                });
            }).catch(error => {
                console.error('There was a problem with the fetch operation:', error);
            });



        }

        async function bindDataSendingNormal() {
            var currencyActual = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'PR/GetDataSending/Normal', {
                method: 'GET', // ระบุ Method เป็น POST
                //headers: {
                //    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                //},
                // body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
            }).then(response => {
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }
                return response.json();
            }).then(dataJson => {

                $("#lbCountNormal").text(dataJson.length);

                var table = $('#tbSending').DataTable({
                    responsive: true,
                    destroy: true,

                    "pageLength": 100,
                    dom:
                        "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'B><'col-sm-4'f>>" +
                        "<'row'<'col-sm-12'tr>>" +
                        "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                    buttons: [{
                        extend: 'excelHtml5',
                        title: 'List_SoftwareControl',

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
                                return row.jigCode;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.jigName;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.prnumber;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                if (row.type == "TDM") {
                                    return row.typeSub
                                }
                                else {
                                    return row.type;
                                }

                            }
                        },

                        {
                            "data": function (row, type, val, meta) {
                                return row.qty;
                            }
                        },
                        {

                            "data": function (row, type, val, meta) {
                                return row.actucPrice + " " + row.currencyActual;
                            }
                        },

                        {

                            "data": function (row, type, val, meta) {
                                //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


                                if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='downloadSending(" + '"' + row.orderId + '"' + "," + '"' + "Normal" + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                }
                                else {
                                    return "";
                                }
                            }
                        },
                    ],


                });
                $('#tbSending thead tr:eq(0) th').each(function (i) {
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
            }).catch(error => {
                console.error('There was a problem with the fetch operation:', error);
            });



        }

        async function downloadSending(orderId, type) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            const res1 = await fetch(URLAPI + 'PR/ExportSending/' + type + '/' + orderId,
                {
                    method: 'GET',
                });


            if (!res1.ok) {
                throw new Error(`API#1 failed: ${res1.status} ${res1.statusText}`);
            }

            const data = await res1.json();

           

            const zip = new JSZip();
            const byteCharacters = atob(data.fileBase64Sending);
            const byteNumbers = Array.from(byteCharacters, c => c.charCodeAt(0));
            const byteArray = new Uint8Array(byteNumbers);
            const blob = new Blob([byteArray], { type: data.contentType });
            // เพิ่มไฟล์เข้า zip
            zip.file(data.fileNameSending, blob);

            if (data.checkFixedRegister) {


                const byteCharacters2 = atob(data.fileBase64ModifySheet);
                const byteNumbers2 = Array.from(byteCharacters2, c => c.charCodeAt(0));
                const byteArray2 = new Uint8Array(byteNumbers2);
                const blob2 = new Blob([byteArray2], { type: data.contentType });
                zip.file(data.fileNameModifySheet, blob2);
            }

            // สร้าง zip แล้วดาวน์โหลด
            zip.generateAsync({ type: "blob" }).then(function (content) {
                const link = document.createElement('a');
                link.href = URL.createObjectURL(content);
                link.download = `${data.prNumber}.zip`;
                link.click();
            });

            $(':loading').loading('stop');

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
                text: "คุณได้รับเอกสาร Sending แล้ว ใช่หรือไม่",
                icon: "warning",
                showCancelButton: true,
                confirmButtonText: "ใช่, ได้รับแล้ว",
                cancelButtonText: "ไม่, ยังไม่ได้รับ",

                reverseButtons: false
            }).then((result) => {
                if (result.isConfirmed) {
                    confirmFile(data, type);
                } else if (result.dismiss === Swal.DismissReason.cancel) {
                    //swalWithBootstrapButtons.fire({
                    //    title: "Cancelled",
                    //    text: "Your imaginary file is safe :)",
                    //    icon: "error"
                    //});
                }
            }); 
        }


        async function confirmFile(data,type)
        {
            data.PrintBy = sessionStorage.Empno;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            try {
                const res2 = await fetch(URLAPI + 'PR/UpdateStatusLoadSending/' + type, {
                    method: 'PUT',
                    headers: { 'Content-Type': 'application/json' },
                    // ส่ง credential เพื่อแลก token
                    body: JSON.stringify(data),
                });

                const result = await res2.json();

                if (!res2.ok) {
                    // กรณี error (HTTP 400)
                    console.error('เกิดข้อผิดพลาดจาก API ' +URLAPI +'PR/UpdateStatusLoadSending/' + type +': ', result.exception, result.innerException);
                    //alert(`ข้อผิดพลาด: ${result.exception}\n${result.exception}`);
                    return;
                }
                bindDataSendingImprove();
                bindDataSendingNormal();
                bindDataSendingImproveSpare();

                //if (!res2.ok) {
                //    // อ่านข้อความ error ที่ส่งกลับมาเป็น plain text
                  
                //    console.error('เกิดข้อผิดพลาดจาก API:', errorMessage);
                //    // หรือแสดงบน UI
                //    alert(`ข้อผิดพลาด: ${errorMessage}`);
                //    return;
                //}
                //else {
                //    swal.fire({
                //            title: "System notification message",
                //            text: "Download successfully",
                //            icon: "success",
                //            dangerMode: true,
                //            confirmButtonClass: "btn-success",
                //            confirmButtonText: "OK",
                //            customClass: {
                //                popup: 'my-custom-popup-class',
                //                title: 'my-custom-title-class',
                //                htmlContainer: 'my-custom-content-class'
                //            }
                //        }).then((result) => {
                //            if (result.isConfirmed) {

                //                bindDataSendingImprove();
                //                bindDataSendingNormal();
                //                bindDataSendingImproveSpare();
                //            }
                //        });
                //}
            }
            catch (error) {
                console.error('ข้อผิดพลาดในการเชื่อมต่อ:', error.message);
                alert('ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้');
            }


            //const result = await res2.json();
            //console.log('ผลลัพธ์จาก API:', result);



            //if (res2.ok) {

                

            //    swal.fire({
            //        title: "System notification message",
            //        text: "Download successfully",
            //        icon: "success",
            //        dangerMode: true,
            //        confirmButtonClass: "btn-success",
            //        confirmButtonText: "OK",
            //        customClass: {
            //            popup: 'my-custom-popup-class',
            //            title: 'my-custom-title-class',
            //            htmlContainer: 'my-custom-content-class'
            //        }
            //    }).then((result) => {
            //        if (result.isConfirmed) {
                        
            //            bindDataSendingImprove();
            //            bindDataSendingNormal();
            //            bindDataSendingImproveSpare();
            //        }
            //    });
            //}
            //else {
            //    let errorResponse;
            //    // ตรวจสอบ Content-Type ก่อนเรียก json() เพื่อป้องกันข้อผิดพลาด
            //    const contentType = res2.headers.get("content-type");
            //    if (contentType && contentType.indexOf("application/json") !== -1) {
            //        errorResponse = await res2.json();
            //    } else {
            //        // สำหรับสถานะที่ไม่มี body เช่น 403 Forbidden
            //        errorResponse = {
            //            errorCode: res2.status === 403 ? "ACCESS_DENIED" : "UNEXPECTED_ERROR",
            //            message: res2.statusText || "An unknown error occurred."
            //        };
            //    }
            //}


            //const profile = await res2.json();
        }
        $(document).ready(function () {


            bindDataSendingImprove();
            bindDataSendingNormal();
            bindDataSendingImproveSpare();
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                }
            });
            $('body').on('click', '#selectAllCheckbox', function (item) {
                selectedItems = [];
                if (this.checked) { // check select status
                    $('.singleCheckbox').each(function () {
                        this.checked = true;
                        selectItem($(this).parent().next().text());
                    });
                } else {

                    $('.singleCheckbox').each(function () {
                        this.checked = false;
                        unselectItem(item);
                    });
                    selectedItems = [];
                }
            });
            $('body').on('click', '#btnExportSending', function (item) {

                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "ExportSending.aspx/exportSending",
                        data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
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

                            $("#modalMsgLoading").modal('toggle');
                            var _data = response.d;

                            if (_data == "True") {

                                swal({
                                    title: "ข้อความแจ้งเตือนจากระบบ",
                                    text: "เรียบร้อยแล้วครับ",
                                    type: "success",
                                    dangerMode: true,
                                    confirmButtonClass: "btn-success",
                                    confirmButtonText: "OK"
                                },

                                    function () {
                                        window.open("/content/TempFile/Sending.xlsx");
                                        $('#btnExportSending').attr('disabled', 'disabled');
                                        $('#btnConfirm').removeAttr("disabled");
                                        // bindData();
                                    });
                            }
                            else {
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
                                    "closeButton": false,
                                    "debug": false,
                                    "newestOnTop": false,
                                    "progressBar": true,
                                    "positionClass": "toast-top-left",
                                    "preventDuplicates": false,
                                    "onclick": null,
                                    "showDuration": "300",
                                    "hideDuration": "1000",
                                    "timeOut": "3000",
                                    "extendedTimeOut": "1000",
                                    "showEasing": "swing",
                                    "hideEasing": "linear",
                                    "showMethod": "fadeIn",
                                    "hideMethod": "fadeOut"

                                });
                            }


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            $('body').on('click', '#btnExportTDM', function (item) {

                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "ExportSending.aspx/exportTDM",
                        data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        beforeSend: function () {
                            $("#modalMsgLoading").modal({
                                backdrop: 'static',
                                keyboard: false
                            });
                            //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                        },
                        success: function (response) {

                            $("#modalMsgLoading").modal('toggle');
                            var _data = response.d;
                            if (_data == "True") {
                                swal({
                                    title: "ข้อความแจ้งเตือนจากระบบ",
                                    text: "เรียบร้อยแล้วครับ",
                                    type: "success",
                                    dangerMode: true,
                                    confirmButtonClass: "btn-success",
                                    confirmButtonText: "OK"
                                },

                                    function () {
                                        window.open("/content/TempFile/TDM.xlsx");
                                        $('#btnExportTDM').attr('disabled', 'disabled');
                                        $('#btnExportSending').removeAttr("disabled");

                                        $('#jsGrid').attr('disabled', 'disabled');
                                        // bindData();
                                    });
                            }
                            else {
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
                                    "closeButton": false,
                                    "debug": false,
                                    "newestOnTop": false,
                                    "progressBar": true,
                                    "positionClass": "toast-top-left",
                                    "preventDuplicates": false,
                                    "onclick": null,
                                    "showDuration": "300",
                                    "hideDuration": "1000",
                                    "timeOut": "3000",
                                    "extendedTimeOut": "1000",
                                    "showEasing": "swing",
                                    "hideEasing": "linear",
                                    "showMethod": "fadeIn",
                                    "hideMethod": "fadeOut"

                                });
                            }


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            $('body').on('click', '#btnConfirm', function (item) {
                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "ExportSending.aspx/exportConfirm",
                        data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
                        contentType: "application/json; charset=utf-8",
                        async: false,
                        dataType: "json",
                        beforeSend: function () {
                            $("#modalMsgLoading").modal({
                                backdrop: 'static',
                                keyboard: false
                            });
                            //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                        },
                        success: function (response) {

                            $("#modalMsgLoading").modal('toggle');
                            var _data = response.d;
                            if (_data == "True") {
                                swal({
                                    title: "ข้อความแจ้งเตือนจากระบบ",
                                    text: "เรียบร้อยแล้วครับ",
                                    type: "success",
                                    dangerMode: true,
                                    confirmButtonClass: "btn-success",
                                    confirmButtonText: "OK"
                                },

                                    function () {
                                        // window.open("/content/TempFile/TDM_Templete.xlsx");
                                        bindData();
                                    });
                            }
                            else {
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
                                    "closeButton": false,
                                    "debug": false,
                                    "newestOnTop": false,
                                    "progressBar": true,
                                    "positionClass": "toast-top-left",
                                    "preventDuplicates": false,
                                    "onclick": null,
                                    "showDuration": "300",
                                    "hideDuration": "1000",
                                    "timeOut": "3000",
                                    "extendedTimeOut": "1000",
                                    "showEasing": "swing",
                                    "hideEasing": "linear",
                                    "showMethod": "fadeIn",
                                    "hideMethod": "fadeOut"

                                });
                            }


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            //bindData();


        });
        function bindData() {
            selectedItems = []
            $.ajax({
                type: "POST",
                url: "LoadSending.aspx/AjaxGetDataWaitLoadSending",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {

                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var table = $('#tbSending').DataTable({
                        responsive: true,
                        destroy: true,

                        "pageLength": 100,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'B><'col-sm-4'f>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,

                        columns: [
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            //{ "data": "ORDER_ID" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.MODEL_ID == null) {
                                        return row.MODEL;
                                    }
                                    else {
                                        return row.MODEL_ID;
                                    }


                                }
                            },

                            // { "data": "MODEL" },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "PRNUMBER" },
                            { "data": "UPDRAWING" },
                            { "data": "SUBLEDGER" },
                            { "data": "ACTUC_PRICE" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.CURRENCY == "THB") {
                                        return row.CURRENCY;
                                    }
                                    else {
                                        return row.CURRENCY;
                                    }


                                }
                            },
                            {
                                "targets": 0,
                                //"visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.TYPE == "INHOUSE") {

                                        return "REV_UP";
                                    }
                                    else {
                                        return row.TYPE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            // { "data": "PROMISED_DATE" },
                            {
                                "targets": 0,
                                "visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + mm + dd) * 1;
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            {
                                "targets": 0,

                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + '-' + mm + '-' + dd);
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            { "data": "USERORDER" },
                            { "data": "JIGRANK" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


                                    if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                    }
                                    else {
                                        return "";
                                    }
                                }
                            },
                        ],
                        order: [[10, "asc"]],

                    });
                    $('#tbSending thead tr:eq(0) th').each(function (i) {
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
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
        }
        function bindDataAfter() {
            selectedItems = []


            $.ajax({
                type: "POST",
                url: "LoadSending.aspx/AjaxGetDataWaitLoadSending",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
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
                    //countWaitcheck = _data.length;
                    //$("#rowsnum").empty();
                    //$("#rowsnum").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    //$(function () {
                    //    $("#jsGrid").jsGrid({
                    //        width: "100%",
                    //        inserting: false,
                    //        sorting: false,
                    //        data: _data,
                    //        paging: true,
                    //        pageSize: 20,
                    //        pageButtonCount: 10,
                    //        pagerContainer: null,
                    //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //        pagePrevText: "ก่อนหน้า",
                    //        pageNextText: "ถัดไป",
                    //        pageFirstText: "หน้าแรก",
                    //        pageLastText: "หน้าสุดท้าย",
                    //        pageNavigatorNextText: "&#8230;",
                    //        pageNavigatorPrevText: "&#8230;",
                    //        onRefreshing: function (args) {
                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },
                    //        fields: [
                    //            {
                    //                headerTemplate: function () {
                    //                    return $("<input>").attr("type", "checkbox").attr("id", "selectAllCheckbox")
                    //                },
                    //                itemTemplate: function (_, item) {
                    //                    return $("<input>").attr("type", "checkbox").attr("class", "singleCheckbox")
                    //                    .prop("checked", $.inArray(item.firstName, selectedItems) > -1)
                    //                    .on("change", function () {
                    //                        $(this).is(":checked") ? selectItem($(this).parent().next().text()) : unselectItem($(this).parent().next().text());
                    //                    });
                    //                },
                    //                align: "center"
                    //                , width: "5%"
                    //            },
                    //            { name: "ORDER_ID", type: "text", width: "15%", title: "ID", css: "h6" },
                    //            { name: "JIG_NAME", type: "text", width: "20%", title: "Jig Name", css: "h6" },
                    //            { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                    //            { name: "MODEL", type: "text", width: "10%", title: "Model", css: "h6" },
                    //            { name: "USE", type: "text", width: "10%", title: "Used W.C.", css: "h6" },
                    //            { name: "QTY", type: "text", width: "5%", title: "Qty", css: "h6" },
                    //            { name: "TYPE", type: "text", width: "5%", title: "Making", css: "h6" },
                    //            { name: "USERORDER", type: "text", width: "5%", title: "By", css: "h6" },


                    //        ]
                    //    });
                    //});

                    var table = $('#tbSending').DataTable({
                        responsive: true,
                        destroy: true,

                        "pageLength": 100,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,
                        columns: [
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            //{ "data": "ORDER_ID" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.MODEL_ID == null) {
                                        return row.MODEL;
                                    }
                                    else {
                                        return row.MODEL_ID;
                                    }


                                }
                            },

                            // { "data": "MODEL" },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "PRNUMBER" },
                            { "data": "UPDRAWING" },
                            { "data": "SUBLEDGER" },
                            { "data": "ACTUC_PRICE" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.CURRENCY == "THB") {
                                        return row.CURRENCY;
                                    }
                                    else {
                                        return "USD";
                                    }


                                }
                            },
                            // { "data": "TYPE" },
                            {
                                "targets": 0,
                                //"visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.TYPE == "INHOUSE") {

                                        return "REV_UP";
                                    }
                                    else {
                                        return row.TYPE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },

                            // { "data": "PROMISED_DATE" },
                            {
                                "targets": 0,
                                "visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + mm + dd) * 1;
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            {
                                "targets": 0,

                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + '-' + mm + '-' + dd);
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            { "data": "USERORDER" },
                            { "data": "JIGRANK" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


                                    if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                    }
                                    else {
                                        return "";
                                    }
                                }
                            },

                        ],
                        order: [[10, "asc"]],
                    });
                    $('#tbSending thead tr:eq(0) th').each(function (i) {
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

                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        var selectedItems = [];
        var selectItem = function (item) {
            var tempData = {};
            $.extend(tempData, {
                PRNUMBER: (item),

            });
            selectedItems.push(tempData);
            if ($(".singleCheckbox").length == $(".singleCheckbox:checked").length) {
                $("#selectAllCheckbox").prop("checked", true);
            } else {
                $("#selectAllCheckbox").prop("checked", false);
            }
        };
        var unselectItem = function (item) {
            var tempData = {};
            $.extend(tempData, {
                PRNUMBER: (item),

            });
            $.each(selectedItems, function (i) {
                if (selectedItems[i].PRNUMBER == item) {
                    selectedItems.splice(i, 1);
                    return false;
                }
            });

            selectedItems = $.grep(selectedItems, function (i) {
                return i !== item;
            });
            if (selectedItems.length == 0) {
                $('#selectAllCheckbox').attr('checked', false);
            }
            if ($(".singleCheckbox").length == $(".singleCheckbox:checked").length) {
                $("#selectAllCheckbox").prop("checked", true);
            } else {
                $("#selectAllCheckbox").prop("checked", false);
            }
        };
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ออกเอกสาร Sending & TDM <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>

                </div>
            </div>

        </div>
    </div>

    <br />
    <div>

        <ul class="nav nav-tabs" role="tablist" style="margin-bottom: 20px">
            <li id="tabPRNormal" role="presentation" class="active"><a href="#normal" aria-controls="home" id="menuPRNormal" role="tab" data-toggle="tab">Sending Narmal
                <label id="lbCountNormal" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>
            <%--<li id="tabPRSparePart" role="presentation"><a href="#sparePart" aria-controls="profile" role="tab" id="menuPRSparePart" data-toggle="tab">Sending Spare Part <span id="lbCountSparePart" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>--%>
            <li id="tabPRImprove" role="presentation"><a href="#improve" aria-controls="profile" role="tab" id="menuPRImprove" data-toggle="tab">Sending Improve ( Jig )
                <label id="lbCountImprove" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>
            <li id="tabPRImproveSpare" role="presentation"><a href="#improve-spare" aria-controls="profile" role="tab" id="menuPRImproveSpare" data-toggle="tab">Sending Improve ( Spare part )
                <label id="lbCountImproveSpare" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>
        </ul>

        <div class="tab-content">
            <div role="tabpanel" class="tab-pane active" id="normal">
                <table id="tbSending" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px;">
                    <thead>
                        <tr>
                            <th style="width: 5%">#</th>
                            <th style="width: 20%">JigName</th>
                            <th style="width: 20%">JigCode</th>
                            <th style="width: 15%">PR</th>
                            <th style="width: 15%">Type</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Unit Price</th>
                            <th style="width: 10%"></th>
                        </tr>
                        <tr>
                            <th style="width: 5%">#</th>
                            <th style="width: 20%">JigName</th>
                            <th style="width: 20%">JigCode</th>
                            <th style="width: 15%">PR</th>
                            <th style="width: 15%">Type</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Unit Price</th>
                            <th style="width: 10%"></th>
                        </tr>

                    </thead>
                </table>
            </div>
            <div role="tabpanel" class="tab-pane" id="improve">
                <table id="tbSendingImprove" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px;">
                    <thead>
                        <tr>
                            <th style="width: 5%">#</th>
                            <th style="width: 20%">JigName</th>
                            <th style="width: 20%">JigCode</th>
                            <th style="width: 15%">PR</th>
                            <th style="width: 15%">Improve</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Unit Price</th>
                            <th style="width: 10%"></th>
                        </tr>
                        <tr>
                            <th style="width: 5%">#</th>
                            <th style="width: 20%">JigName</th>
                            <th style="width: 20%">JigCode</th>
                            <th style="width: 15%">PR</th>
                            <th style="width: 15%">Improve</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Unit Price</th>
                            <th style="width: 10%"></th>
                        </tr>

                    </thead>

                </table>
            </div>
            <div role="tabpanel" class="tab-pane" id="improve-spare">
                <table id="tbSendingImproveSpare" class="table table-striped table-bordered table-hover" style="width: 70%; font-size: 13px;">
                    <thead>
                        <tr>
                            <th style="width: 3%">#</th>
                            <th style="width: 30%">Improve Fixed,Temp,PR</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%"></th>

                        </tr>
                        <tr>
                            <th>#</th>
                            <th style="width: 30%">Improve Fixed,Temp,PR</th>
                            <th>Qty</th>
                            <th></th>

                        </tr>

                    </thead>

                </table>
            </div>
        </div>
    </div>
</asp:Content>
