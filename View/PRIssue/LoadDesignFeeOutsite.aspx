<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="LoadDesignFeeOutsite.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.LoadDesignFeeOutsite" %>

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
        //function ComfirmFile(OrderID) {
        //    //var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
        //    // if (r == true) {
        //    var tempData = {};
        //    $.ajax({
        //        type: "POST",
        //        url: "LoadDesignFeeOutsite.aspx/exportConfirm",
        //        //    data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
        //        data: '{OrderID: "' + OrderID + '"}',
        //        contentType: "application/json; charset=utf-8",
        //        dataType: "json",
        //        async: false,
        //        beforeSend: function () {


        //        },
        //        success: function (response) {
        //            var _data = response.d;
        //            if (_data == "true") {
        //                bindDataAfter();

        //            }
        //            else {
        //                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
        //                    "closeButton": false,
        //                    "debug": false,
        //                    "newestOnTop": false,
        //                    "progressBar": true,
        //                    "positionClass": "toast-top-left",
        //                    "preventDuplicates": false,
        //                    "onclick": null,
        //                    "showDuration": "300",
        //                    "hideDuration": "1000",
        //                    "timeOut": "3000",
        //                    "extendedTimeOut": "1000",
        //                    "showEasing": "swing",
        //                    "hideEasing": "linear",
        //                    "showMethod": "fadeIn",
        //                    "hideMethod": "fadeOut"

        //                });
        //            }


        //        },
        //        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
        //            alert(errorThrown);
        //            $(':loading').loading('stop');

        //            // $("#modalMsgLoading").modal('toggle');
        //        }

        //    });
        //}
        //function ExportDesignFee(OrderID, PRNumber) {
        //    var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
        //    if (r == true) {
        //        var tempData = {};

        //        $.ajax({
        //            type: "POST",
        //            url: "LoadDesignFeeOutsite.aspx/exportDesignFee",
        //            data: '{OrderID: "' + OrderID + '"}',
        //            contentType: "application/json; charset=utf-8",
        //            dataType: "json",
        //            async: false,
        //            beforeSend: function () {
        //                $('body ').loading({
        //                    theme: 'dark',
        //                    message: 'Please wait...',
        //                    start: true
        //                });
        //            },
        //            success: function (response) {
        //                var _data = response.d;

        //                if (_data == "True") {
        //                    if (PRNumber == "null") {
        //                        window.open("/content/TempFile/" + OrderID + "_DesignFee.xlsx");
        //                    }
        //                    else {
        //                        window.open("/content/TempFile/" + PRNumber.replace("/", "_") + "_DesignFee.xlsx");
        //                    }

        //                    const swalWithBootstrapButtons = Swal.mixin({
        //                        customClass: {
        //                            confirmButton: "btn btn-success btn-lg",
        //                            cancelButton: "btn btn-danger btn-lg",
        //                            popup: 'my-custom-popup-class',
        //                            title: 'my-custom-title-class',
        //                            htmlContainer: 'my-custom-content-class'

        //                        },
        //                        buttonsStyling: false
        //                    });
        //                    swalWithBootstrapButtons.fire({
        //                        title: "Are you sure?",
        //                        text: "คุณได้รับไฟล์ทั้งหมดแล้วใช่หรือไม่ ?",
        //                        icon: "warning",
        //                        showCancelButton: true,
        //                        confirmButtonText: "ใช่, ได้รับแล้ว",
        //                        cancelButtonText: "ไม่, ยังไม่ได้รับ",

        //                        reverseButtons: false
        //                    }).then((result) => {
        //                        if (result.isConfirmed) {
        //                            ComfirmFile(OrderID);

        //                        } else if (
        //                            /* Read more about handling dismissals below */
        //                            result.dismiss === Swal.DismissReason.cancel) {
        //                            //swalWithBootstrapButtons.fire({
        //                            //    title: "Cancelled",
        //                            //    text: "Your imaginary file is safe :)",
        //                            //    icon: "error"
        //                            //});
        //                        }
        //                    });

        //                }
        //                else {

        //                    alert(_data);
        //                }

        //                $(':loading').loading('stop');
        //            },
        //            error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
        //                alert(errorThrown);
        //                $(':loading').loading('stop');
        //            }

        //        });
        //    }
        //}
        //function bindData() {
        //    selectedItems = []
        //    $.ajax({
        //        type: "POST",
        //        url: "LoadDesignFeeOutsite.aspx/AjaxGetDataWaitLoadDesignFee",
        //        data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
        //        contentType: "application/json; charset=utf-8",
        //        dataType: "json",
        //        sync: false,
        //        beforeSend: function () {

        //            $('body ').loading({
        //                theme: 'dark',
        //                message: 'Please wait...',
        //                start: true
        //            });
        //            //$("#modalMsgLoading").modal({
        //            //    backdrop: 'static',
        //            //    keyboard: false
        //            //});
        //            //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
        //        },
        //        success: function (response) {
        //            _data = response.d;
        //            _data = $.parseJSON(_data);


        //            var table = $('#tbSending').DataTable({
        //                responsive: true,
        //                destroy: true,

        //                "pageLength": 100,
        //                dom:
        //                    "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
        //                    "<'row'<'col-sm-12'tr>>" +
        //                    "<'row'<'col-sm-5'i><'col-sm-7'p>>",
        //                buttons: [{
        //                    extend: 'excelHtml5',
        //                    title: 'List_SoftwareControl',

        //                }],
        //                data: _data,

        //                columns: [
        //                    //{
        //                    //    "data": "id",
        //                    //    render: function (data, type, row, meta) {
        //                    //        return meta.row + meta.settings._iDisplayStart + 1;
        //                    //    }
        //                    //},
        //                    //{ "data": "ORDER_ID" },
        //                    {
        //                        "targets": 0,
        //                        "data": function (row, type, val, meta) {
        //                            if (row.MODEL_ID == null) {
        //                                return row.MODEL;
        //                            }
        //                            else {
        //                                return row.MODEL_ID;
        //                            }


        //                        }
        //                    },

        //                    // { "data": "MODEL" },
        //                    { "data": "JIG_CODE" },
        //                    { "data": "JIG_NAME" },
        //                    { "data": "PRNUMBER" },
        //                    { "data": "UPDRAWING" },
        //                    { "data": "SUBLEDGER" },
        //                    { "data": "ACTUC_PRICE" },
        //                    //{ "data": "DESIGN_COST" },
        //                    {
        //                        "targets": 0,
        //                        //"visible": false,
        //                        "data": function (row, type, val, meta) {
        //                            return parseFloat(row.DESIGN_COST * 1000).toFixed(2);
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    {
        //                        "targets": 0,
        //                        //"visible": false,
        //                        "data": function (row, type, val, meta) {
        //                            if (row.TYPE == "INHOUSE") {

        //                                return "REV_UP";
        //                            }
        //                            else {
        //                                return row.TYPE;
        //                            }
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    // { "data": "PROMISED_DATE" },
        //                    {
        //                        "targets": 0,
        //                        "visible": false,
        //                        "data": function (row, type, val, meta) {
        //                            if (row.PROMISED_DATE != null) {
        //                                var ukDatea = row.PROMISED_DATE.split('/');
        //                                var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
        //                                var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
        //                                return (ukDatea[2] + mm + dd) * 1;
        //                            }
        //                            else {
        //                                return row.DELDATE;
        //                            }
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    {
        //                        "targets": 0,

        //                        "data": function (row, type, val, meta) {
        //                            if (row.PROMISED_DATE != null) {
        //                                var ukDatea = row.PROMISED_DATE.split('/');
        //                                var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
        //                                var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
        //                                return (ukDatea[2] + '-' + mm + '-' + dd);
        //                            }
        //                            else {
        //                                return row.DELDATE;
        //                            }
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    { "data": "USERORDER" },
        //                    {
        //                        "targets": 0,
        //                        "data": function (row, type, val, meta) {
        //                            //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


        //                            if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
        //                                return "<button type='button' class='btn btn-primary btn-xs'  onclick='exportDesignFree(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Download</button>";
        //                            }
        //                            else {
        //                                return "";
        //                            }
        //                        }
        //                    },
        //                ],
        //                order: [[10, "asc"]],

        //            });
        //            $('#tbSending thead tr:eq(0) th').each(function (i) {
        //                var title = $(this).text();
        //                $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

        //                $('input', this).on('keyup change', function () {
        //                    if (table.column(i).search() !== this.value) {
        //                        table
        //                            .column(i)
        //                            .search(this.value)
        //                            .draw();
        //                    }
        //                });
        //            });


        //            $(':loading').loading('stop');
        //            //$("#modalMsgLoading").modal('toggle');
        //        },
        //        error: function (XMLHttpRequest, textStatus, errorThrown) {
        //            alert(errorThrown);
        //            $(':loading').loading('stop');
        //        }
        //    });
        //}
        //function bindDataAfter() {
        //    selectedItems = []
        //    $.ajax({
        //        type: "POST",
        //        url: "LoadDesignFeeOutsite.aspx/AjaxGetDataWaitLoadDesignFee",
        //        data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
        //        contentType: "application/json; charset=utf-8",
        //        dataType: "json",
        //        sync: false,
        //        beforeSend: function () {


        //            //$("#modalMsgLoading").modal({
        //            //    backdrop: 'static',
        //            //    keyboard: false
        //            //});
        //            //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
        //        },
        //        success: function (response) {
        //            _data = response.d;
        //            _data = $.parseJSON(_data);


        //            var table = $('#tbSending').DataTable({
        //                responsive: true,
        //                destroy: true,

        //                "pageLength": 100,
        //                dom:
        //                    "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
        //                    "<'row'<'col-sm-12'tr>>" +
        //                    "<'row'<'col-sm-5'i><'col-sm-7'p>>",
        //                buttons: [{
        //                    extend: 'excelHtml5',
        //                    title: 'List_SoftwareControl',

        //                }],
        //                data: _data,

        //                columns: [
        //                    //{
        //                    //    "data": "id",
        //                    //    render: function (data, type, row, meta) {
        //                    //        return meta.row + meta.settings._iDisplayStart + 1;
        //                    //    }
        //                    //},
        //                    //{ "data": "ORDER_ID" },
        //                    {
        //                        "targets": 0,
        //                        "data": function (row, type, val, meta) {
        //                            if (row.MODEL_ID == null) {
        //                                return row.MODEL;
        //                            }
        //                            else {
        //                                return row.MODEL_ID;
        //                            }


        //                        }
        //                    },

        //                    // { "data": "MODEL" },
        //                    { "data": "JIG_CODE" },
        //                    { "data": "JIG_NAME" },
        //                    { "data": "PRNUMBER" },
        //                    { "data": "UPDRAWING" },
        //                    { "data": "SUBLEDGER" },
        //                    { "data": "ACTUC_PRICE" },
        //                    //{ "data": "DESIGN_COST" },
        //                    {
        //                        "targets": 0,
        //                        //"visible": false,
        //                        "data": function (row, type, val, meta) {
        //                            return parseFloat(row.DESIGN_COST * 1000).toFixed(2);
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    {
        //                        "targets": 0,
        //                        //"visible": false,
        //                        "data": function (row, type, val, meta) {
        //                            if (row.TYPE == "INHOUSE") {

        //                                return "REV_UP";
        //                            }
        //                            else {
        //                                return row.TYPE;
        //                            }
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    // { "data": "PROMISED_DATE" },
        //                    {
        //                        "targets": 0,
        //                        "visible": false,
        //                        "data": function (row, type, val, meta) {
        //                            if (row.PROMISED_DATE != null) {
        //                                var ukDatea = row.PROMISED_DATE.split('/');
        //                                var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
        //                                var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
        //                                return (ukDatea[2] + mm + dd) * 1;
        //                            }
        //                            else {
        //                                return row.DELDATE;
        //                            }
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    {
        //                        "targets": 0,

        //                        "data": function (row, type, val, meta) {
        //                            if (row.PROMISED_DATE != null) {
        //                                var ukDatea = row.PROMISED_DATE.split('/');
        //                                var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
        //                                var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
        //                                return (ukDatea[2] + '-' + mm + '-' + dd);
        //                            }
        //                            else {
        //                                return row.DELDATE;
        //                            }
        //                            //return row.PROMISED_DATE;
        //                        }
        //                    },
        //                    { "data": "USERORDER" },
        //                    {
        //                        "targets": 0,
        //                        "data": function (row, type, val, meta) {
        //                            //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


        //                            if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
        //                                return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportDesignFee(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Download</button>";
        //                            }
        //                            else {
        //                                return "";
        //                            }
        //                        }
        //                    },
        //                ],
        //                order: [[10, "asc"]],

        //            });
        //            $('#tbSending thead tr:eq(0) th').each(function (i) {
        //                var title = $(this).text();
        //                $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

        //                $('input', this).on('keyup change', function () {
        //                    if (table.column(i).search() !== this.value) {
        //                        table
        //                            .column(i)
        //                            .search(this.value)
        //                            .draw();
        //                    }
        //                });
        //            });

        //            $(':loading').loading('stop');

        //            //$("#modalMsgLoading").modal('toggle');
        //        },
        //        error: function (XMLHttpRequest, textStatus, errorThrown) {

        //        }
        //    });
        //}

        async function downloadDesignFree(orderId) {

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });
            const res2 = await fetch(` ${URLAPI}PR/ExportDesignFree/${orderId}`,
                {
                    method: 'GET',
                });
            if (!res2.ok) {
                throw new Error(`${URLAPI}PR/GetDataWaitLoadDesignFree : ${res2.status} ${res2.statusText}`);
            }

            const data = await res2.json();
            const byteCharacters = atob(data.fileBase64Sending);
            const byteNumbers = Array.from(byteCharacters, c => c.charCodeAt(0));
            const byteArray = new Uint8Array(byteNumbers);
            const blob = new Blob([byteArray], { type: data.contentType });

            const url = window.URL.createObjectURL(blob);
            // สร้าง element สำหรับลิงก์ดาวน์โหลด
            const downloadLink = document.createElement('a');
            downloadLink.href = url;
            downloadLink.download = data.fileNameSending; // ชื่อไฟล์ที่ต้องการดาวน์โหลด
            document.body.appendChild(downloadLink);
            // คลิกที่ลิงก์เพื่อดาวน์โหลดไฟล์
            downloadLink.click();

            // ลบ element ลิงก์ดาวน์โหลดออกจาก DOM
            document.body.removeChild(downloadLink);

            // ลบ URL object ออกจากหน่วยความจำ
            window.URL.revokeObjectURL(url);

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
                text: "คุณได้รับเอกสาร Design free แล้ว ใช่หรือไม่",
                icon: "warning",
                showCancelButton: true,
                confirmButtonText: "ใช่, ได้รับแล้ว",
                cancelButtonText: "ไม่, ยังไม่ได้รับ",
                reverseButtons: false
            }).then((result) => {
                if (result.isConfirmed) {
                    receivedFile(orderId);
                } else if (result.dismiss === Swal.DismissReason.cancel) {

                }
            });


        }
        async function readDataWaitLoad() {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            const res1 = await fetch(` ${URLAPI}PR/GetDataWaitLoadDesignFree`,
                {
                    method: 'GET',
                });


            if (!res1.ok) {
                throw new Error(`${URLAPI}PR/GetDataWaitLoadDesignFree : ${res1.status} ${res1.statusText}`);
            }

            const data = await res1.json();


            $(':loading').loading('stop');
            var table = $('#tbDesignFree').DataTable({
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

                data: data,
                columns: [
                    {
                        "data": "id",
                        render: function (data, type, row, meta) {
                            return meta.row + meta.settings._iDisplayStart + 1;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.modelId;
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
                            return row.updrawing;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.subledger;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.actucPrice;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            var designCost = (parseFloat(row.designCost) * 1000).toFixed(2);

                            return designCost;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.type;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.promisedDate;
                        }
                    },
                    {

                        "data": function (row, type, val, meta) {
                            return row.userorder;
                        }
                    },
                    {
                        "data": function (row, type, val, meta) {

                            const htmlString = `<button type='button' class='btn btn-primary btn-xs' onclick='downloadDesignFree(\`${row.orderId}\`);'><i class='fa fa-cloud-download'></i> Download</button>`;


                            return htmlString;
                           
                        }
                    }
                 
                    
                ],

                initComplete: function () {
                    var api = this.api();

                    // เลือก TH ในแถวที่สองของ HEAD (แถวที่ใช้สำหรับ Filter)
                    $('#tbDesignFree thead tr:eq(0) th').each(function (i) {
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

        }
        async function receivedFile(orderId) {


            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            $('body ').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            const res3 = await fetch(` ${URLAPI}PR/ReceivedDesignFree/${orderId}`,
                {
                    method: 'PUT',
                });


            if (!res3.ok) {
                throw new Error(`${URLAPI}PR/ReceivedDesignFree : ${res3.status} ${res3.statusText}`);
            }

            const data = await res3.json();
            readDataWaitLoad();



        }

        $(document).ready(function () {

            //bindData();

            var table = $('#tbSending').DataTable();
            table.state.clear();
            readDataWaitLoad();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Download Design Fee for outsite order <i class="glyphicon glyphicon-send"></i></div>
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
    <div class="table-responsive">
        <table id="tbDesignFree" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px;">

            <thead>
                <tr>
                    <th style="width: 3%">#</th>
                    <th style="width: 10%">Model</th>
                    <th style="width: 10%">Jig Code</th>
                    <th style="width: 20%">Jig Name</th>
                    <th style="width: 5%">PR</th>
                    <th style="width: 5%">PO</th>
                    <th style="width: 5%">Subledger</th>
                    <th style="width: 5%">Actual Price</th>
                    <th>Design Cost</th>
                    <th style="width: 5%">Type</th>
                   
                    <th style="width: 5%">PremisDate</th>
                    <th style="width: 5%">Order By</th>
                    <th style="width: 8%"></th>
                </tr>
                <tr id="tbl_headerSpare1">
                     <th style="width: 3%">#</th>
                    <th class="no-sort">Model</th>
                    <th class="no-sort">Jig Code</th>
                    <th class="no-sort">Jig Name</th>
                    <th class="no-sort">PR</th>
                    <th class="no-sort">PO</th>
                    <th class="no-sort">Subledger</th>
                    <th style="width: 5%">Actual Price</th>
                    <th>Design Cost</th>
                    <th>Type</th>
                  
                    <th style="width: 12%">PremisDate</th>
                    <th class="no-sort">Order By </th>
                    <th class="no-sort"></th>
                </tr>

            </thead>


        </table>
    </div>
</asp:Content>
