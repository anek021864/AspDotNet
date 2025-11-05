<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckComfirmationSheet.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.CheckComfirmationSheet" %>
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
        var jSondata = [];
        function setApproval(controlNo) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'Incoming/GetApproval', {
                method: 'POST', // ระบุ Method เป็น POST
                headers: {
                    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                },
                body: JSON.stringify(controlNo), // แปลง JavaScript object เป็น JSON string
            })
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`HTTP error! status: ${response.status}`);
                    }
                    return response.json();
                })
                .then(dataJson => {
                    $("#lbPrepareBy").html(dataJson[0].approveBy + "<br />" + dataJson[0].approveDate);

                    var tbApproval = $('#tbApproval').DataTable({
                        responsive: true,
                        orderable: false,
                        destroy: true,
                        autoWidth: false,
                        deferRender: true,
                        stateSave: true,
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
                                    return row.fullName;
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return row.wc;
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return row.approveDate;
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return row.status;
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return row.remark;
                                }
                            }

                        ]
                    });

                })
                .catch(error => {
                    console.error('setApproval :', error);
                });

        }
        async function setHeaderTable(dataStock) {
            var copyDataStock;
            var count;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            await fetch(URLAPI + 'Incoming/GetTopicConfirmationSheet', {
                method: 'GET', // ระบุ Method เป็น POST
                headers: {
                    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                },
                //body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
            })
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`HTTP error! status: ${response.status}`);
                    }
                    return response.json();
                })
                .then(data => {
                    const categoryCounts = {};
                    // อ้างอิงไปยัง <tr> ที่ต้องการเพิ่ม TH เข้าไป

                    const $headerRow = $('#tableHeaderRow');
                    $headerRow.empty();

                    $headerRow.append('<th style="width: 3%">No.</th>');
                    $headerRow.append('<th style="width: 8%">Jig Code</th>');
                    $headerRow.append('<th>Jig Name</th>');
                    $headerRow.append('<th style="width: 4%">Phase</th>');
                    $headerRow.append('<th style="width: 4%">Type</th>');
                    $headerRow.append('<th style="width: 10%">Jig No.</th>');
                    $headerRow.append('<th style="width: 3%"></th>');

                    // วนลูปข้อมูลและเพิ่ม TH
                    var i = 1;

                    data.forEach(item => {
                        const category = item.categoryName;
                        categoryCounts[category] = (categoryCounts[category] || 0) + 1;

                        // const $newTh = $('<th class="vertical-text-split">').html(item.topicCheck); // สร้าง TH พร้อมคลาส vertical-text 
                        //$headerRow.append('<th data-header-id="' + item.topicId + '" class="vertical-text-split" data-toggle="tooltip" data-placement="bottom" title="' + item.topicCheck +'" data-bs-custom-class="custom-tooltip-font">' + item.topicCheck + '</th>'); // เพิ่ม TH เข้าไปใน TR
                        $headerRow.append('<th data-header-id="' + item.topicId + '" class="vertical-text-split"><div class="tooltip2">' + item.topicCheck + '<span class="tooltiptext">' + item.topicCheck + '</span></div></th>');
                    });
                    $headerRow.append('<th style="width: 12%">Remark</th>');
                    count = data;

                    copyDataStock = dataStock
                    // console.log(categoryCounts);
                    const $headerRow0 = $('#tableHeaderRow0');
                    $headerRow0.empty();
                    $headerRow0.append('<th colspan="7"></th>');
                    for (const categoryName in categoryCounts) {
                        if (Object.hasOwnProperty.call(categoryCounts, categoryName)) { // ตรวจสอบเพื่อให้แน่ใจว่าเป็น property ของ object เอง
                            const count = categoryCounts[categoryName];
                            $headerRow0.append('<th style="text-align: center" colspan="' + count + '">' + categoryName + '</th>');
                        }
                    }

                })
                .catch(error => {
                    console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                });


            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            var listDataStock = [];
            dataStock.forEach(item => {

                listDataStock.push(item.stockId);
            });

            $("#lbModel").text(dataStock[0].model);
            $("#lbUsePlace").text(dataStock[0].usePlace);
            await fetch(URLAPI + 'Incoming/GetDataStock', {
                method: 'POST', // ระบุ Method เป็น POST
                headers: {
                    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                },
                body: JSON.stringify(listDataStock), // แปลง JavaScript object เป็น JSON string
            })
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`HTTP error! status: ${response.status}`);
                    }
                    return response.json();
                })
                .then(data => {

                    const $tbody = $('#tbbody');
                    $tbody.empty(); // ***** สำคัญ: ล้างเนื้อหาเก่าใน tbody ออกไปก่อน *****

                    // วนลูปข้อมูลและเพิ่ม TH
                    var ic = 1;

                    data.forEach(item => {
                        const $newRow = $('<tr>');
                        $newRow.append($('<td>').text(ic));
                        $newRow.append($('<td>').text(item.jigCode));
                        $newRow.append($('<td>').text(item.jigName));
                        $newRow.append($('<td>').text(item.phase));
                        $newRow.append($('<td>').text(item.type));
                        $newRow.append($('<td class="jig-no">').text(item.stockId));
                        $newRow.append(
                            $('<td class="jig-no">')

                                .append($('<button type="button">').addClass('btn btn-default btn-sm').append($('<i>').addClass('fa fa-rotate-left')) // เพิ่ม icon ที่นี่.addClass('my-button-class')
                                    .on('click', function () { // เพิ่ม Event Handler ตรงนี้เลย!
                                        // 'this' ในที่นี้คือปุ่มที่ถูกคลิก


                                        $("#modalConfirmation").modal("toggle");
                                        const clickedButtonStockId = item.stockId;
                                        //  alert('คุณคลิกปุ่มสำหรับ Stock ID: ' + clickedButtonStockId);


                                        const table = document.getElementById('tbConfirmation');

                                        // Check if the table exists before proceeding
                                        if (table) {
                                            // Get all the rows within the table's tbody (or the table itself if no tbody)
                                            const rows = table.querySelectorAll('tr'); // This selects all <tr> elements

                                            // The number of rows is the length of the NodeList
                                            const rowCount = rows.length;

                                            if (rowCount < 4) {
                                                alert("Can't return !");
                                                return false;
                                            }

                                            // If you only want to count data rows (excluding header rows), you might target tbody rows:
                                            // const dataRows = table.querySelectorAll('tbody tr');
                                            // const dataRowCount = dataRows.length;
                                            // console.log('Number of data rows:', dataRowCount);

                                        } else {
                                            console.log('Table not found. Please make sure the table has the correct ID.');
                                            return false;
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
                                            input: "text",
                                            text: "Please input reason to return.",
                                            icon: "warning",
                                            showCancelButton: true,
                                            confirmButtonText: "Yes, Return",
                                            cancelButtonText: "No, Close",

                                            reverseButtons: false
                                        }).then((result) => {
                                            if (result.isConfirmed) {
                                                var data = {

                                                    "stockId": clickedButtonStockId,
                                                    "controlNumber": $("#lbControlNo").text(),
                                                    "phase": "string",
                                                    "type": "string",
                                                    "topicId": "1",
                                                    "result": "",
                                                    "remark": result.value

                                                };
                                                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                                                //URLAPI = "http://localhost:5246/";
                                                fetch(URLAPI + 'Incoming/ReurnJig', {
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
                                                        alert("Return completed");
                                                        seemore(jSondata);
                                                        //console.log('สร้างโพสต์ใหม่สำเร็จ seemore:', dataJson);
                                                    })
                                                    .catch(error => {
                                                        console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                                                    });

                                            } else if (result.dismiss === Swal.DismissReason.cancel) {

                                            }
                                        });




                                    })) // เพิ่มปุ่มเข้าไป
                        );

                        count.forEach(dataTemp => {
                            //console.log('stockId:', dataTemp.stockId);
                            //console.log('topicId:', dataTemp.topicId);
                            var checked = false;

                            for (const dataStock of copyDataStock) {
                                if (item.stockId === dataStock.stockId && dataTemp.topicId === dataStock.topicId) {
                                    checked = true;
                                }

                            }

                            if (checked) {
                                const $checkCell = $('<td class="check-cell">'); // ใส่ class="check-cell"
                                //const $checkbox = $('<i class="fa fa-check-square fa-1.5x">'); // ใส่ class="check-box"
                                const $checkbox = $('<input type="checkbox" class="check-box" checked onclick="return false;">'); // ใส่ class="check-box"

                                $checkCell.append($checkbox);
                                $newRow.append($checkCell);
                            }
                            else {
                                const $checkCell = $('<td class="check-cell">'); // ใส่ class="check-cell"
                                // const $checkbox = $('<input type="checkbox" class="check-box" onclick="return false;"> '); // ใส่ class="check-box"
                                const $checkbox = $('<span >');
                                $checkCell.append($checkbox).css('font-size', '15px').text('-');
                                $newRow.append($checkCell);
                            }

                        });



                        $newRow.append($('<td>').text(item.useWc));
                        $tbody.append($newRow); // เพิ่มแถวใหม่เข้าไปใน tbody
                        ic++;

                    });

                    // console.log('สร้างโพสต์ใหม่สำเร็จ tedt:', data);
                })
                .catch(error => {
                    console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                });
        }
        function seemore(jsonDataString) {
            jSondata = jsonDataString;
            const controlNumber = JSON.parse(decodeURIComponent(jsonDataString));
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'Incoming/GetDetailConfirmationSheet', {
                method: 'POST', // ระบุ Method เป็น POST
                headers: {
                    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                },
                body: JSON.stringify(controlNumber.controlNumber), // แปลง JavaScript object เป็น JSON string
            })
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`HTTP error! status: ${response.status}`);
                    }
                    return response.json();
                })
                .then(dataJson => {


                    if (controlNumber.approveNext != sessionStorage.Empno) {
                        $("#btnConfirm").css("display", "none");
                        $("#lbCheckBy").css("display", "block");
                        $("#lbCheckBy").text("Wait "+controlNumber.checkBy);
                    }
                    else {
                        $("#btnConfirm").css("display", "block");
                        $("#lbCheckBy").css("display", "none");
                    }

                  
                    $("#lbControlNo").text(controlNumber.controlNumber);
                    $("#lbUsePlace").text(controlNumber.usePlace);
                    $("#lbModel").text(controlNumber.model);
                    $("#lbDepartment").text(controlNumber.department);
                    setApproval(controlNumber.controlNumber);
                    setHeaderTable(dataJson);
                    $("#modalConfirmation").modal('show');
                    console.log('สร้างโพสต์ใหม่สำเร็จ seemore:', dataJson);
                })
                .catch(error => {
                    console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                });




        }
        function bindData() {

            var data = {
                "controlNumber": "2", 
                "approveNext": sessionStorage.Empno,
                "currentStaus": "1",
                 
            };

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'Incoming/GetDataWaitCheckConfirmationSheet', {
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

                    if (dataJson.length == 0) {
                        var data = {
                            "controlNumber": "2",
                            "approveNext": "",
                            "currentStaus": "1",

                        };

                        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                        //URLAPI = "http://localhost:5246/";
                        fetch(URLAPI + 'Incoming/GetDataWaitCheckConfirmationSheet', {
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

                                var tbWaitCheck = $('#tbWaitCheck').DataTable({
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
                                                return row.controlNumber;
                                            }
                                        },
                                        {
                                            "data": function (row, type, val, meta) {
                                                return row.model;
                                            }
                                        },
                                        {
                                            "data": function (row, type, val, meta) {
                                                return row.department;
                                            }
                                        },
                                        {
                                            "data": function (row, type, val, meta) {
                                                return row.currentStaus;
                                            }
                                        },
                                        {
                                            "data": function (row, type, val, meta) {
                                                return row.createBy;
                                            }
                                        },
                                        {
                                            "data": function (row, type, val, meta) {
                                                const dataToPass = {

                                                    controlNumber: row.controlNumber,
                                                    department: row.department,
                                                    usePlace: row.usePlace,
                                                    model: row.model,
                                                    currentStaus: "string",
                                                    createBy: "",
                                                    checkBy: row.checkBy,
                                                    approveNext: row.approveNext

                                                };
                                                const jsonDataString = encodeURIComponent(JSON.stringify(dataToPass));
                                                return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + jsonDataString + '"' + ");'   ><i class='fa fa-arrow-right'></i> Click </button>";
                                            }
                                        },
                                    ]
                                });
                                $('#tbWaitCheck thead tr:eq(0) th').each(function (i) {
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
                    else {

                        var tbWaitCheck = $('#tbWaitCheck').DataTable({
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
                                        return row.controlNumber;
                                    }
                                },
                                {
                                    "data": function (row, type, val, meta) {
                                        return row.model;
                                    }
                                },
                                {
                                    "data": function (row, type, val, meta) {
                                        return row.department;
                                    }
                                },
                                {
                                    "data": function (row, type, val, meta) {
                                        return row.currentStaus;
                                    }
                                },
                                {
                                    "data": function (row, type, val, meta) {
                                        return row.createBy;
                                    }
                                },
                                {
                                    "data": function (row, type, val, meta) {
                                        const dataToPass = {

                                            controlNumber: row.controlNumber,
                                            department: row.department,
                                            usePlace: row.usePlace,
                                            model: row.model,
                                            currentStaus: "string",
                                            createBy: "",
                                            checkBy : row.checkBy,
                                             approveNext: row.approveNext
                                        };
                                        const jsonDataString = encodeURIComponent(JSON.stringify(dataToPass));
                                        return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + jsonDataString + '"' + ");'   ><i class='fa fa-arrow-right'></i> Click </button>";
                                    }
                                },
                            ]
                        });
                        $('#tbWaitCheck thead tr:eq(0) th').each(function (i) {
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

                    }
                   
                })
                .catch(error => {
                    console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                });
        }
        function checkConfirmationSheet() {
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
                text: "You won't be able revert this!",
                icon: "warning",
                showCancelButton: true,
                confirmButtonText: "Yes, Approve",
                cancelButtonText: "No, Return",

                reverseButtons: false
            }).then((result) => {
                if (result.isConfirmed) {
                    var data = {
                        "statusId": "2",
                        "controlNumber": $("#lbControlNo").text(),
                        "approveBy": sessionStorage.Empno,
                        "approveDate": "1",
                        "remark": ""
                    };

                    var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                    //URLAPI = "http://localhost:5246/";
                    fetch(URLAPI + 'Incoming/CheckConfirmationSheet', {
                        method: 'POST', // ระบุ Method เป็น POST
                        headers: {
                            'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                        },
                        body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
                    }).then(response => {
                        if (!response.ok) {
                            throw new Error(`HTTP error! status: ${response.status}`);
                        }
                        return response.json();
                    }).then(dataJson => {
                        swal.fire({
                            title: "System notification message",
                            text: "Confirmation Sheet approved successfully",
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
                                $("#modalConfirmation").modal('toggle');
                                bindData();
                            }
                        });
                      
                    }).catch(error => {
                            console.error('เกิดข้อผิดพลาด Incoming/CheckConfirmationShee:', error);
                    });
                   // console.log(data);
                }
                else if (result.dismiss === Swal.DismissReason.cancel) {

                    $("#modalConfirmation").modal('toggle');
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
                        inputAttributes: {
                            autocapitalize: "off"
                        },
                        text: "Please input reason to return.",
                        icon: "warning",
                        showCancelButton: true,
                        confirmButtonText: "Confirm, Return",
                        cancelButtonText: "No, Close",
                        reverseButtons: false
                    }).then((result) => {
                        if (result.value == "") {
                            alert("Please input reason to return!");
                            return false;
                        }
                        if (result.isConfirmed) {
                            var data = {
                                "statusId": "100",
                                "controlNumber": $("#lbControlNo").text(),
                                "approveBy": sessionStorage.Empno,
                                "approveDate": "1",
                                "remark": result.value,
                            };
                            //console.log(data);
                            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                            //URLAPI = "http://localhost:5246/";
                            fetch(URLAPI + 'Incoming/CheckConfirmationSheet', {
                                method: 'POST', // ระบุ Method เป็น POST
                                headers: {
                                    'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                                },
                                body: JSON.stringify(data), // แปลง JavaScript object เป็น JSON string
                            }).then(response => {
                                if (!response.ok) {
                                    throw new Error(`HTTP error! status: ${response.status}`);
                                }
                                return response.json();
                            }).then(dataJson => {
                                swal.fire({
                                    title: "System notification message",
                                    text: "Confirmation Sheet return successfully",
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
                                        //$("#modalConfirmation").modal('toggle');
                                        bindData();
                                    }
                                });
                            }).catch(error => {
                                console.error('เกิดข้อผิดพลาด Incoming/CheckConfirmationShee:', error);
                            });
                        }
                    });

                }
            });
        }
        $(document).ready(function () {
            bindData();
            $('body').on('click', '#btnConfirm', function () {
                checkConfirmationSheet();
            });
        });
    </script>

    <style>
        input:read-only {
            background-color: lightgray;
            border: 4px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

   
    <h2><b class="fa fa-clock-o"></b><b>Wait check document list </b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />


  
    

    <table id="tbWaitCheck" class="table table-bordered table-hover">
        <thead>
            <tr>
                <th style="width: 5%">#</th>
                <th>Control No.</th>
                <th>Model</th>
                <th style="width: 10%">Dept.</th>
                <th>Status</th>
                <th>Issue By</th>
                <th style="width: 5%"></th>
            </tr>
            <tr>
                <th>#</th>
                <th>Control No.</th>
                <th>Model</th>
                <th>Dept.</th>
                <th>Status</th>
                <th>Issue By</th>
                <th></th>
            </tr>
        </thead>
    </table>

    <modal id="modalConfirmation" tabindex="-1" class="modal fade bd-example-modal-lg"  data-bs-focus="false">
        <div class="modal-dialog" style="width: 95%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div style="border-style:solid; border-color: #000000;padding:10px 10px 10px 10px">
                        <div class="row">
                            <div class="col-md-12" style="text-align: center">
                                <label style="font-size: 25px">Jig&Tool Confirmation  Sheet Rank C</label>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-md-12" style="text-align: right">
                                Control No.
                             <label id="lbControlNo" style="font-size: 15px">CD92 25-02-0001</label>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-md-8" style="text-align: left">

                                <div class="col-md-12">
                                    Department :
                                    <label id="lbDepartment" />

                                </div>
                                <div class="col-md-12">
                                    Use Place :
                                    <label id="lbUsePlace" />

                                </div>
                                <div class="col-md-12">
                                    Model :
                                    <label id="lbModel"></label>
                                </div>

                            </div>
                            <div class="col-md-4" style="text-align: left">
                                <table class="table table-sm table-bordered table-responsive-sm text-center" style="font-size: 14px">
                                    <tr>
                                        <th style="width: 25%">Prepare</th>
                                        <th style="width: 25%">Check</th>
                                        <th style="width: 25%">Approve</th>
                                    </tr>
                                    <tr>

                                        <td>
                                            <label id="lbPrepareBy">
                                                Mana<br />
                                                13-Jul-2024</label></td>
                                        <td>
                                            <label id="lbCheckBy">
    Mana<br />
    13-Jul-2024</label>
                                            <button style="width: 100%; font-weight: bold" type="button" id="btnConfirm" class="btn btn-primary"><i class="fa fa-check"></i>&nbsp;&nbsp;Check</button>
                                        </td>
                                        <td></td>
                                    </tr>

                                </table>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-md-12">Jig & Tool Inspection Control (ใส่เครื่องหมาย  <i class="fa fa-check"></i>= ผ่านการตรวจสอบ)</div>
                            <div class="col-md-12">
                                <table id="tbConfirmation" class="table table-bordered" style="width: 100%; font-size: 14px; vertical-align: middle">
                                    <thead>
                                        <tr id="tableHeaderRow0">
                                            <th colspan="8"></th>
                                            <th style="text-align: center" colspan="4">ตรวจสอบทางด้านเครื่องกล 
                                            </th>
                                            <th style="text-align: center" colspan="4">ตรวจสอบทางด้านไฟฟ้า</th>
                                            <th style="text-align: center" colspan="4">อื่นๆ</th>
                                        </tr>
                                        <tr id="tableHeaderRow">
                                            <%--<th style="width: 3%">No.</th>
                      <th style="width: 10%">Jig Code</th>
                      <th>Jig Name</th>
                      <th style="width: 5%">Phase</th>
                      <th style="width: 5%">Type</th>
                      <th style="width: 10%">Jig No.</th>--%>
                                        </tr>
                                        <%-- <tr>
                      <th style="width: 3%">No.</th>
                      <th style="width: 10%">Jig Code</th>
                      <th>Jig Name</th>
                      <th style="width: 5%">Phase</th>
                      <th style="width: 5%">Type</th>
                      <th style="width: 10%">Jig No</th>
                      <th class="vertical-text">ส่วนที่เคลื่อนที่ได้มีความราบรื่นและไม่ติดขัด</th>
                      <th class="vertical-text">ตำแหน่งยึดและจุดเชื่อมต่อต้องไม่หลุดหรือหลวม</th>
                      <th class="vertical-text">อุปกรณ์นิวเมติกต้องไม่รั่ว</th>
                      <th class="vertical-text">การใช้งานตรงตาม Concept</th>

                      <th class="vertical-text">เช็คอุปกรณ์แสดงผลการทำงาน</th>
                      <th class="vertical-text">ฟังชั่นการทำงานถูกต้อง</th>
                      <th class="vertical-text">เช็คอุปกรณ์ประกอบไม่ชำรุดเสียหาย</th>
                      <th class="vertical-text">การป้องกันการรั่วของกระแสไฟฟ้า</th>

                      <th class="vertical-text">ไม่ส่งผลต่อคุณภาพของผลิตภัณฑ์</th>
                      <th class="vertical-text">ต้องไม่ก่อให้เกิดมลภาวะและทำลายสิ่งแวดล้อม</th>
                      <th class="vertical-text">ต้องไม่ส่งผลกระทบที่ไม่ดีต่อร่างกายของผู้ใช้งาน</th>
                      <th class="vertical-text-split">การ SET UP JIG  มีการกำหนดทิศทางของ                PART ให้ยืนยันจาก ASS,Y DWG ทุกครั้ง</th>
                      <th>Remark</th>
                  </tr>--%>
                                    </thead>
                                    <tbody id="tbbody" style="font-size: 12px">
                                        <tr>
                                            <td>1</td>
                                            <td>QC5-3615-A01</td>
                                            <td>Jig Name for test system</td>
                                            <td>ข้อมูล A2</td>
                                            <td>ข้อมูล A2</td>
                                            <td>QC53615A01-01</td>
                                            <td></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>
                                                <input type="checkbox" /></td>
                                            <td>test test test test test test</td>
                                        </tr>

                                    </tbody>
                                </table>
                            </div>

                        </div>
                    </div>
                    <div class="row m-1 p-2" style="overflow-x: auto">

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
    </modal>

</asp:Content>