<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="OnprocessMaking.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.OnprocessMaking" %>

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
        var Search = [];
        var infoPage;
        var pageLength;


        function seemore(stockId, times) {
            var result = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";


            fetchAndDisplayTimeline(stockId);


            const data = {
                StockId: "4",
                Times: "5",
                StatusTransfer: "1",
                FromDept: sessionStorage.DivCls
            };

            //$.ajax({
            //    type: "POST",
            //    url: URLAPI + "Incoming/GetDataTimeLine44", // URL ของ API endpoint ที่ต้องการเรียกใช้
            //    data: JSON.stringify(stockId), // ส่งข้อมูลแบบ JSON
            //    contentType: "application/json; charset = utf - 8", // ระบุ content type
            //    sync: false,
            //    beforeSend: function () {
            //        $('body ').loading({
            //            theme: 'dark',
            //            message: 'Please wait...',
            //            start: true
            //        });
            //    },
            //    success: function (response) {

            //        $(':loading').loading('stop');
            //    },
            //    error: function (XMLHttpRequest, textStatus, errorThrown) {
            //       // alert(errorThrown);
            //        $(':loading').loading('stop');
            //    }
            //});


            $("#staticBackdrop").modal();
        }

        async function fetchAndDisplayTimeline(stockId) {
            const API_URL = 'http://localhost:5246/Incoming/GetDataTimeLine'; // **เปลี่ยนเป็น URL ของ API ของคุณ**
            const timelineList = document.getElementById('timelineList');
            const loadingDiv = document.getElementById('loading');
            const errorDiv = document.getElementById('error');

            // แสดง Loading และซ่อน Error, ล้างเนื้อหาเก่า
            loadingDiv.style.display = 'block';
            errorDiv.style.display = 'none';
            timelineList.innerHTML = ''; // ล้างเนื้อหาเก่า (รวมถึง loading/error ด้วย)

            // สร้าง loading element ใหม่หลังจากล้าง
            const newLoadingDiv = document.createElement('div');
            newLoadingDiv.id = 'loading';
            newLoadingDiv.className = 'text-center text-muted';
            newLoadingDiv.textContent = 'Loading timeline data...';
            timelineList.appendChild(newLoadingDiv);


            try {
                const jsonStringToSend = JSON.stringify(stockId);
                const response = await fetch(API_URL, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json' // สำคัญมาก: ระบุว่าเป็น JSON
                    },
                    body: jsonStringToSend // ส่ง JSON string ใน body
                });
                

                if (!response.ok) {
                    const errorText = await response.text();
                    throw new Error(`HTTP error! status: ${response.status} - ${errorText}`);
                }

                const data = await response.json(); // แปลง JSON response เป็น JavaScript object

                // ลบ loading element ออกเมื่อข้อมูลมาถึง
                timelineList.removeChild(newLoadingDiv);

                displayTimeline(data, timelineList);

            } catch (error) {
                console.error('Error fetching timeline data:', error);
                // ลบ loading element ออกแล้วแสดง error
                if (timelineList.contains(newLoadingDiv)) {
                    timelineList.removeChild(newLoadingDiv);
                }
                const newErrorDiv = document.createElement('div');
                newErrorDiv.id = 'error';
                newErrorDiv.className = 'text-center text-danger';
                newErrorDiv.textContent = `Failed to load timeline: ${error.message}`;
                timelineList.appendChild(newErrorDiv);

            }
        }

        function displayTimeline(timelineEvents, containerElement) {
            if (!timelineEvents || timelineEvents.length === 0) {
                containerElement.innerHTML = '<p class="text-center text-muted">No timeline events to display.</p>';
                return;
            }

            timelineEvents.forEach(event => {
                const listItem = document.createElement('li'); // สร้าง li element
                // ไม่ต้องมี class timeline-item เพราะ ul.timeline > li จะจัดการ style

                // Header: Type and Date (ใช้ label เหมือนใน HTML เดิมของคุณ)
                const typeLabel = document.createElement('label');
                typeLabel.textContent = event.type + " -> ";
                listItem.appendChild(typeLabel);

                const dateLabel = document.createElement('label');
                dateLabel.classList.add('float-right'); // ใช้ float-right ของ Bootstrap
                dateLabel.textContent = event.date;
                listItem.appendChild(dateLabel);

                // Responsible Person
                if (event.responsible) {
                    const responsibleP = document.createElement('p');
                    responsibleP.textContent = `${event.responsible.code} ${event.responsible.name}`;
                    listItem.appendChild(responsibleP);
                }

                // Documents, Debug Details, Judgement
                // เราจะสร้าง div ภายใน p (เหมือนใน HTML เดิม) หรือใช้ p หลายอัน
                const detailsP = document.createElement('p'); // ใช้ p สำหรับรายละเอียดเพิ่มเติม

                if (event.documents && event.documents.length > 0) {
                    event.documents.forEach(doc => {
                        const docLink = document.createElement('a');
                        docLink.href = doc.url;
                        docLink.target = "_blank";
                        const icon = document.createElement('i');
                        icon.classList.add('fa', 'fa-download');
                        docLink.appendChild(icon);
                        docLink.append(doc.name); // append text content
                        detailsP.appendChild(docLink);
                        detailsP.appendChild(document.createElement('br')); // เพิ่ม <br /> เหมือนใน HTML เดิม
                    });
                }

                // Debug Details (เฉพาะ Type == "Debug")
                if (event.type === "Debug" && event.details) {
                    detailsP.innerHTML += `
                Plan : ${event.details.plan}<br />
                Actual : ${event.details.actual}<br />
                Debug time : ${event.details.debugTimeHr} Hr<br />
            `;
                }

                // Append detailsP only if it has content
                if (detailsP.innerHTML.trim() !== '' || (event.documents && event.documents.length > 0)) {
                    listItem.appendChild(detailsP);
                }


                // Preventive maintenance, Repair, Problem Report (ถ้าเป็นเหตุการณ์แยก)
                // ตามโครงสร้าง HTML เดิมของคุณคือ li ที่มีแค่ label และ a
                if (event.type === "Preventive maintenance" || event.type === "Repair" || event.type === "Problem Report") {
                    const actionLabel = document.createElement('label');
                    const actionLink = document.createElement('a');
                    actionLink.style.color = '#000000'; // สีดำตาม HTML เดิม
                    actionLink.href = event.url || '#'; // ถ้ามี URL ใน API ให้ใช้
                    actionLink.textContent = event.type;
                    actionLabel.appendChild(actionLink);
                    listItem.appendChild(actionLabel);
                }


                containerElement.appendChild(listItem); // เพิ่ม li เข้าไปใน ul
            });
        }

        function bindData() {


            var result = "";

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            const data = {
                StockId: "4",
                Times: "5",
                StatusTransfer: "1",
                FromDept: sessionStorage.DivCls
            };

            $.ajax({
                type: "POST",
                url: URLAPI + "Incoming/GetDataOnProcessMaking", // URL ของ API endpoint ที่ต้องการเรียกใช้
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


                    var table = $('#tbOnprocessMaking').DataTable({
                        responsive: true,
                        orderable: false,
                        destroy: true,
                        autoWidth: false,
                        deferRender: true,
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
                                    return row.s.stockId;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.s.jigName;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.s.revInstock;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.s.jigrank;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.v.status;
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    var str = row.v.promisedDate;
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

                                    if (row.s.responsBy == null) {
                                        return row.s.userorder;
                                    }
                                    else {

                                        return row.s.responsBy;
                                    }
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "";
                                    //return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.stockId + '"' + "," + '"' + row.times + '"' + ");'   ><i class='fa fa-chevron-circle-right'></i> See more </button>";
                                }
                            },
                        ]
                    });
                    $('#tbOnprocessMaking thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                                Search[i] = this.value;
                            }
                        });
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
            bindData();
        });
    </script>

    <style>
        /* styles.css */

        /* Custom thumbnail styling (จากตัวอย่างก่อนหน้า) */
        .custom-thumbnail {
            padding: 20px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            background-color: #fff;
            margin-bottom: 30px; /* Space below the thumbnail */
        }

            .custom-thumbnail img {
                max-width: 100px; /* Adjust size of the image */
                height: auto;
                display: block;
                margin: 0 auto 20px; /* Center image and add margin below */
            }

            .custom-thumbnail .caption h3 {
                margin-top: 0;
                color: #333;
                font-size: 1.5rem;
            }

            .custom-thumbnail .caption label {
                font-weight: bold;
                color: #555;
                margin-bottom: 5px; /* Spacing between labels */
            }


        /* Timeline base styles (รวมและปรับปรุงจากที่คุณให้มา) */
        ul.timeline {
            list-style-type: none;
            position: relative;
            padding-left: 0; /* Remove default ul padding */
            margin-left: 5px; /* Space for the line and dots */
        }

            ul.timeline:before {
                content: ' ';
                background: #d4d9df; /* Line color */
                display: inline-block;
                position: absolute;
                left: 15px; /* Position of the vertical line relative to ul */
                width: 2px;
                height: 100%;
                z-index: 400;
            }

            ul.timeline > li {
                margin: 30px 0px;
                /*padding-left: 90px;*/ /* Space for the dot and its content */
                position: relative;
                background-color: #f8f9fa; /* Light background for each item */
                border-radius: 8px;
                padding: 15px 40px;
                
                box-shadow: 0 2px 5px rgba(0,0,0,0.05);
                z-index: 2; /* Ensure items are above the line */
            }

                ul.timeline > li:before {
                    content: ' ';
                    background: white; /* Dot background */
                    display: inline-block;
                    position: absolute;
                    border-radius: 50%;
                    border: 3px solid #22c0e8; /* Dot border color */
                    left: 4px; /* Position of the dot relative to li */
                    width: 20px;
                    height: 20px;
                    z-index: 400;
                    top: 15px; /* Adjust vertical position of the dot */
                }

        /* Specific styling for elements within timeline items */
        .timeline-header {
            
            display: flex;
            justify-content: space-between;
            align-items: flex-start; /* Align items to the top */
            margin-bottom: 8px;
        }

        .timeline-type {
            font-size: 1.25rem;
            font-weight: 600;
            color: #007bff;
            margin-right: 15px; /* Space between type and date */
        }

        .timeline-date {
            font-size: 0.95rem;
            color: #6c757d;
            font-weight: 500;
            white-space: nowrap; /* Prevent date from wrapping */
        }

        .timeline-responsible {
            font-size: 0.9rem;
            color: #888;
            margin-top: 5px;
            margin-bottom: 10px;
        }

        .timeline-documents ul {
            list-style: none;
            padding-left: 0;
            margin-top: 10px;
            border-top: 1px solid #eee;
            padding-top: 10px;
        }

        .timeline-documents li {
            margin-bottom: 5px;
        }

        .timeline-documents a {
            color: #007bff;
            text-decoration: none;
            font-size: 0.9em;
        }

            .timeline-documents a:hover {
                text-decoration: underline;
            }

        .timeline-details {
            background-color: #e9ecef;
            padding: 10px;
            border-radius: 5px;
            margin-top: 15px;
            font-size: 0.9em;
            color: #343a40;
        }

        /* Optional: Adjust Font Awesome icon size */
        .fa-download {
            margin-right: 5px;
        }

        /* Styles for loading and error messages */
        #loading, #error {
            text-align: center;
            padding: 20px;
            font-size: 1.1em;
        }

        #loading {
            color: #888;
        }

        #error {
            color: red;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><b class="fa fa-clock-o"></b><b>On-Process making list </b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <table id="tbOnprocessMaking" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
        <thead>
            <tr>
                <th style="width: 3%"></th>
                <th>Label ID</th>
                <th>Jig Name</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Status</th>
                <th>Promised date</th>
                <th>Response by</th>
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
                <th></th>
            </tr>
        </thead>
    </table>
    <modal id="staticBackdrop" class="modal fade bd-example-modal-lg" data-backdrop="static" data-keyboard="false" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="staticBackdropLabel">Modal title</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="row" style="display: none">
                        <div class="col-md-12">
                            <div class="row">
                                <div class="col-sm-12 col-md-12">
                                    <div class="thumbnail">
                                        <img src="../../images/Instrument.png" alt="...">
                                        <div class="caption">
                                            <h3>
                                                <label>Label Id : </label>
                                                <label>QC53615A01-10</label>
                                            </h3>

                                            <label>Jig Code : </label>
                                            &nbsp;<label>QC5-3615-A01</label>

                                            <br />
                                            <label>Location : </label>
                                            &nbsp;<label>F56 / C3-6</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="container mt-5 mb-5">
                                <div class="row">
                                    <div class="col-md-6 offset-md-3">
                                        <h4>Timeline</h4>
                                        <ul class="timeline">
                                            <li>
                                                <label href="#" class="float-right">
                                                    Design -> 21 March, 2014 
                                                </label>
                                                <p>[J3] [PDE-RA] Mr. Anek Kansanthia</p>

                                                <p>
                                                    Request spec sheet : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    Drawing : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    Design review : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    Estimate cost : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    Inspection standard : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    User manual : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                </p>

                                            </li>
                                            <li>
                                                <label href="#">Order -> </label>
                                                <label href="#" class="float-right">4 March, 2014</label>
                                                <p>[J3] [PDE-RA] Mr. Anek Kansanthia</p>



                                            </li>
                                            <li>
                                                <label href="#">Receive -> </label>
                                                <label href="#" class="float-right">1 April, 2014</label>
                                                <p>[J3] [PDE-RA] Mr. Anek Kansanthia</p>
                                                <p>
                                                    Invoice : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    Inspection :  <a href="#"><i class="fa fa-download"></i>Download</a>
                                                </p>
                                            </li>
                                            <li>
                                                <label href="#">Debug -> </label>
                                                <label href="#" class="float-right">1 April, 2014</label>
                                                <p>[J3] [PDE-RA] Mr. Anek Kansanthia</p>
                                                <p>
                                                    Plan : 25-Apr-2025
           <br />
                                                    Actual : 25-Apr-2025
            <br />
                                                    Debug time : 360 Hr
                                                </p>

                                            </li>
                                            <li>
                                                <label href="#">Judement -> </label>
                                                <label href="#" class="float-right">1 April, 2014</label>
                                                <p>[J3] [PDE-RA] Mr. Anek Kansanthia</p>
                                                <p>
                                                    Confirmation sheet : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                    <br />
                                                    Verification sheet : <a href="#"><i class="fa fa-download"></i>Download</a>
                                                </p>
                                            </li>
                                            <li>
                                                <label href="#">Send to user -> </label>
                                                <label href="#" class="float-right">1 April, 2014</label>
                                                <p>[J3] [PDE-RA] Mr. Anek Kansanthia</p>
                                            </li>
                                            <li>
                                                <label href="#">User receive -> </label>
                                                <label href="#" class="float-right">1 April, 2014</label>
                                                <p>[J3] [PDE-RA] Mr. Token Topic</p>
                                            </li>
                                            <li>
                                                <label><a style="color: #000000" href="#">Preventive maintenance</a></label>

                                            </li>
                                            <li>
                                                <label><a style="color: #000000" href="#">Repair</a></label>

                                            </li>
                                            <li>
                                                <label><a style="color: #000000" href="#">Problem Report</a></label>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>


                    </div>


                    <div class="row">
                        <div class="col-md-12">
                            <div class="row">
                                <div class="col-sm-12 col-md-12">
                                    <div class="thumbnail custom-thumbnail">
                                        <img src="../../images/Instrument.png" alt="Instrument Image">
                                        <div class="caption">
                                            <h3>
                                                <label>Label Id : </label>
                                                <label id="labelId">QC53615A01-10</label>
                                            </h3>

                                            <label>Jig Code : </label>
                                            &nbsp;<label id="jigCode">QC5-3615-A01</label><br />
                                            <label>Jig Name : </label>
                                            &nbsp;<label id="jigName">H50 EF ROLLER3 UNIT CHEMICAL APPLY JIG</label>
                                            <br />
                                            <label>Revision : </label>
                                            &nbsp;<label id="revision">001</label>
                                            <br />
                                            <label>Rank : </label>
                                            &nbsp;<label id="rank">A</label>
                                            <br />
                                            <label>Control by : </label>
                                            &nbsp;<label id="controlBy">N560 / PDE-RA</label>
                                            <br />
                                            <label>Location : </label>
                                            &nbsp;<label id="location">F56 / C3-6</label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-12">

                            <div class="row">
                                <div class="col-md-12">
                                    <h4 class="mb-4">Timeline</h4>
                                    <ul id="timelineList" class="timeline">
                                        <div id="loading" class="text-center text-muted">Loading timeline data...</div>
                                        <div id="error" class="text-center text-danger" style="display: none;"></div>
                                    </ul>
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary">Understood</button>
                </div>
            </div>
        </div>
    </modal>
</asp:Content>
