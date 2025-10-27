<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="IssueDocument.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.IssueDocument" %>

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
        async function setCheckBy() {

            $("#slCheckBy").empty();
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
               //URLAPI = "http://localhost:5246/";
               await fetch(URLAPI + 'Incoming/GetDataJ3Up', {
                   method: 'POST', // ระบุ Method เป็น POST
                   headers: {
                       'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                   },
                   body: JSON.stringify(sessionStorage.DivCls), // แปลง JavaScript object เป็น JSON string
               })
                   .then(response => {
                       if (!response.ok) {
                           throw new Error(`HTTP error! status: ${response.status}`);
                       }
                       return response.json();
                   })
                   .then(dataJson => {
                       $("#slCheckBy").append('<option value=' + "0" + '>' + "--- Please select ---" + '</option>');
                       $.each(dataJson, function (data, value) {

                           $("#slCheckBy").append('<option value=' + value.empno + '>' + value.positionId + ' ' + value.firstName + ' ' + value.lastName + '</option>');
                       });

                   })
                   .catch(error => {
                       console.error('setApproval :', error);
                   });

           }
        function setModel() {
            $("#slModel").empty();
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'Incoming/GetModel', {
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
                    $("#slModel").append('<option value=' + "0" + '>' + "--- Please select ---" + '</option>');
                    $.each(data, function (data, value) {

                        $("#slModel").append('<option value=' + value.modelId + '>' + value.modelName + '</option>');
                    });

                    console.log('สร้างโพสต์ใหม่สำเร็จ:', data);
                })
                .catch(error => {
                    console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                });
        }

        function seemore(stockId, promisedDate, debugPlan, jigName, jigRank,orderId) {
            var arrPromisedDate = promisedDate.split(" ");
            $("#txtPlanDebug").val(debugPlan);
            $("#lbName").text(sessionStorage.Welcome + " >>  " + sessionStorage.BrandID.toUpperCase() + "  " + sessionStorage.Position.toUpperCase());
            $("#txtPromidesDate").val(arrPromisedDate[0]);
            $("#lbJigName").text(jigName);
            $("#lbStockID").text(stockId);
            $("#lbOrderId").text(orderId);
            setModel();

            if (jigRank.toUpperCase() == "C") {
                $("#divRankC").show();
                $("#divRankB2Up").hide();
            }
            else {
                $("#divRankC").hide();
                $("#divRankB2Up").show();
            }
            $("#staticBackdrop").modal();
        }
        var model = [];
        let selectedModels = []; // ต้องประกาศตัวแปรนี้ไว้นอกฟังก์ชัน DataTables
        function bindDataRankC(rank) {
            var result = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            $.ajax({
                type: "POST",
                url: URLAPI + "Incoming/GetDataWaitIssueDocument", // URL ของ API endpoint ที่ต้องการเรียกใช้
                data: JSON.stringify(rank), // ส่งข้อมูลแบบ JSON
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

                    $("#lbCountRankC").text(response.length);

                    tbCRank = $('#tbCRank').DataTable({
                        responsive: true,
                        orderable: false,
                        destroy: true,
                        autoWidth: false,
                        deferRender: true,
                        pageLength: -1,
                        //stateSave: true,
                        dom:
                            "<'row'<'col-sm-4'><'col-sm-2'><'col-sm-2'B><'col-sm-4'f>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'OnProcess-list',

                        }],
                        data: response,
                        'columnDefs': [
                            {
                                'targets': 0,
                                'checkboxes': {

                                    'selectRow': true,
                                    'selectAll': false,
                                    select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                        class: 'os', // หรือ 'multi', 'single', 'api'
                                        selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                    },
                                    'selectCallback': function (nodes, selected) {

                                        const currentRowData = tbCRank.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                        const currentModel = currentRowData.model;
                                        const currentRowStockId = currentRowData.stockId; // ใช้ stockId เป็นตัวระบุที่ไม่ซ้ำกัน
                                        const currentRowUse = currentRowData.useWc;

                                        if (selected) {
                                        
                                            if (selectedModels.length === 0) {

                                                selectedModels.push({ model: currentModel, stockId: currentRowStockId, usePlace: currentRowUse });
                                            }
                                            else {

                                                const firstSelectedModel = selectedModels[0].model;
                                                if (currentModel !== firstSelectedModel) {
                                                    alert("Please select the same model.!");
                                                    $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                    tbCRank.row($(nodes[0]).closest('tr')).deselect();

                                                    return false;
                                                }
                                                else {
                                                    selectedModels.push({ model: currentModel, stockId: currentRowStockId, usePlace: currentRowUse });
                                                }
                                            }
                                        }
                                        else {
                                            // ลบ model และ stockId ออกจาก array
                                            selectedModels = selectedModels.filter(item => item.stockId !== currentRowStockId);
                                            // หากไม่มีอะไรเลือกแล้ว ให้เคลียร์ array
                                            if (selectedModels.length === 0) {
                                                selectedModels = [];
                                            }
                                        }

                                       
                                    },
                                    'selectAllCallback': function (nodes, selected, indeterminate) {
                                       
                                    }

                                }
                            }
                        ],
                        columns: [
                            
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.stockId;
                                }
                            },
                            {
                                /*"targets": 0,*/
                                "data": function (row, type, val, meta) {
                                    return row.stockId;
                                }
                            },
                            {
                                /*"targets": 0,*/
                                "data": function (row, type, val, meta) {
                                    return row.jigName;
                                }
                            },
                            {
                                //"targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.rev;
                                }
                            },
                            {
                                //"targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.rank;
                                }
                            },
                            {
                                //"targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.status;
                                }
                            },
                            {
                                //"targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.model;
                                }
                            },
                            {
                                //"targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.useWc;
                                }
                            },
                            {
                               /* "targets": 0,*/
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
                               /* "targets": 0,*/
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
                                /*"targets": 0,*/
                                "data": function (row, type, val, meta) {

                                    return row.receiveBy;
                                }
                            },
                            {
                              /*  "targets": 0,*/
                                "data": function (row, type, val, meta) {


                                    return row.receiveDate;

                                }
                            },
                            {
                                /*  "targets": 0,*/
                                "data": function (row, type, val, meta) {


                                    return row.judementReason;

                                }
                            },

                            
                            //{
                            //    "targets": 0,
                            //    "data": function (row, type, val, meta) {
                            //        return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.stockId + '"' + "," + '"' + row.promisedDate + '"' + "," + '"' + row.debugPlan + '"' + "," + '"' + row.jigName + '"' + "," + '"' + row.rank + '"' + ");'   ><i class='fa fa-arrow-right'></i> Click </button>";
                            //    }
                            //},
                        ]
                    });

              






                    $('#tbCRank thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (tbCRank.column(i).search() !== this.value) {
                                tbCRank
                                    .column(i)
                                    .search(this.value)
                                    .draw();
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
        function bindDataRankB2Up(rank) {
            var result = "";
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            $.ajax({
                type: "POST",
                url: URLAPI + "Incoming/GetDataWaitIssueDocument", // URL ของ API endpoint ที่ต้องการเรียกใช้
                data: JSON.stringify(rank), // ส่งข้อมูลแบบ JSON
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

                    $("#lbCountRankB2Up").text(response.length);
                    tbB2UpRank = $('#tbB2UpRank').DataTable({

                        orderable: false,
                        destroy: true,
                        autoWidth: false,
                        deferRender: true,
                        stateSave: true,
                        pageLength: 25,
                        dom:
                            "<'row'<'col-sm-4'><'col-sm-2'><'col-sm-2'B><'col-sm-4'f>>" +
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
                                    return row.stockId ;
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
                                    return row.model;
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
                                /*  "targets": 0,*/
                                "data": function (row, type, val, meta) {


                                    return row.judementReason;

                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                     
                                     
                                        return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.stockId + '"' + "," + '"' + row.promisedDate + '"' + "," + '"' + row.debugPlan + '"' + "," + '"' + row.jigName + '"' + "," + '"' + row.rank + '"' + "," + '"' + row.orderId + '"' + ");'   ><i class='fa fa-arrow-right'></i> Click </button>";
                                }
                            },
                        ]
                    });

                    $('#tbB2UpRank thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (tbB2UpRank.column(i).search() !== this.value) {
                                tbB2UpRank
                                    .column(i)
                                    .search(this.value)
                                    .draw();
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
        async function setHeaderTable(dataStock) {
            try {
                const URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>';
                  // const URLAPI = "http://localhost:5246/";

                  // เรียกข้อมูลหัวตาราง
                  const responseTopic = await fetch(URLAPI + 'Incoming/GetTopicConfirmationSheet', {
                      method: 'GET',
                      headers: {
                          'Content-Type': 'application/json',
                      },
                  });

                  if (!responseTopic.ok) {
                      throw new Error(`HTTP error! status: ${responseTopic.status}`);
                  }

                  const dataTopic = await responseTopic.json();
                  const categoryCounts = {};
                  const $headerRow = $('#tableHeaderRow');
                  $headerRow.empty();
                  $headerRow.append('<th style="width: 3%">No.</th>');
                  $headerRow.append('<th style="width: 8%">Jig Code</th>');
                  $headerRow.append('<th>Jig Name</th>');
                  $headerRow.append('<th style="width: 4%">Phase</th>');
                  $headerRow.append('<th style="width: 4%">Type</th>');
                  $headerRow.append('<th style="width: 10%">Jig No.</th>');

                  dataTopic.forEach(item => {
                      const category = item.categoryName;
                      categoryCounts[category] = (categoryCounts[category] || 0) + 1;

                      $headerRow.append(
                          `<th data-header-id="${item.topicId}" class="vertical-text-split">
              <div class="tooltip2">${item.topicCheck}
                  <span class="tooltiptext">${item.topicCheck}</span>
              </div>
          </th>`
                      );
                  });

                  $headerRow.append('<th style="width: 12%">Remark</th>');
                  const count = parseInt(dataTopic.length);

                  const $headerRow0 = $('#tableHeaderRow0');
                  $headerRow0.empty();
                  $headerRow0.append('<th colspan="6"></th>');
                  for (const categoryName in categoryCounts) {
                      if (Object.hasOwnProperty.call(categoryCounts, categoryName)) {
                          const count = categoryCounts[categoryName];
                          $headerRow0.append(`<th style="text-align: center" colspan="${count}">${categoryName}</th>`);
                      }
                  }

                  // เตรียมข้อมูล stock
                  const listDataStock = dataStock.map(item => item.stockId);
                  $("#lbModel").text(dataStock[0].model);
                  $("#lbUsePlace").text(dataStock[0].usePlace);

                  // เรียกข้อมูล stock
                  const responseStock = await fetch(URLAPI + 'Incoming/GetDataStock', {
                      method: 'POST',
                      headers: {
                          'Content-Type': 'application/json',
                      },
                      body: JSON.stringify(listDataStock),
                  });

                  if (!responseStock.ok) {
                      throw new Error(`HTTP error! status: ${responseStock.status}`);
                  }

                  const dataStockResult = await responseStock.json();
                  const $tbody = $('#tbbody');
                  $tbody.empty();

                  let ic = 1;
                  dataStockResult.forEach(item => {
                      const $newRow = $('<tr>');
                      $newRow.append($('<td>').text(ic));
                      $newRow.append($('<td>').text(item.jigCode));
                      $newRow.append($('<td>').text(item.jigName));
                      $newRow.append($('<td>').text(item.phase));
                      $newRow.append($('<td>').text(item.type));
                      $newRow.append($('<td class="jig-no">').text(item.stockId));

                      for (let i = 0; i < count; i++) {
                          const $checkCell = $('<td class="check-cell">');
                          const $checkbox = $('<input type="checkbox" class="check-box">');
                          $checkCell.append($checkbox);
                          $newRow.append($checkCell);
                      }

                      $newRow.append($('<td>').text(item.useWc));
                      $tbody.append($newRow);
                      ic++;
                  });

                  console.log('สร้างโพสต์ใหม่สำเร็จ:', dataStockResult);
              } catch (error) {
                  console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
              }
          }
        function setHeaderTable__(dataStock) {

            var count;
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            fetch(URLAPI + 'Incoming/GetTopicConfirmationSheet', {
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


                    // วนลูปข้อมูลและเพิ่ม TH
                    var i = 1;

                    data.forEach(item => {
                        const category = item.categoryName;
                        categoryCounts[category] = (categoryCounts[category] || 0) + 1;

                        // const $newTh = $('<th class="vertical-text-split">').html(item.topicCheck); // สร้าง TH พร้อมคลาส vertical-text 
                        //$headerRow.append('<th data-header-id="' + item.topicId + '" class="vertical-text-split">' + item.topicCheck + '</th>'); // เพิ่ม TH เข้าไปใน TR
                        $headerRow.append('<th data-header-id="' + item.topicId + '" class="vertical-text-split"><div class="tooltip2">' + item.topicCheck + '<span class="tooltiptext">' + item.topicCheck + '</span></div></th>');
                    });
                    $headerRow.append('<th style="width: 12%">Remark</th>');
                    count = parseInt(data.length);
                    // console.log(categoryCounts);
                    const $headerRow0 = $('#tableHeaderRow0');
                    $headerRow0.empty();
                    $headerRow0.append('<th colspan="6"></th>');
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
            fetch(URLAPI + 'Incoming/GetDataStock', {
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

                        for (i = 0; i < count; i++) {
                            const $checkCell = $('<td class="check-cell">'); // ใส่ class="check-cell"
                            const $checkbox = $('<input type="checkbox" class="check-box">'); // ใส่ class="check-box"

                            $checkCell.append($checkbox);
                            $newRow.append($checkCell);
                        }
                        $newRow.append($('<td>').text(item.useWc));

                        $tbody.append($newRow); // เพิ่มแถวใหม่เข้าไปใน tbody
                        ic++;

                    });

                    console.log('สร้างโพสต์ใหม่สำเร็จ:', data);
                })
                .catch(error => {
                    console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                });






        }
        function checkUncheckedRows() {
            const $tbody = $('#tbbody');
            const $rows = $tbody.find('tr'); // เลือกทุกแถวใน tbody

            let uncheckedRows = []; // Array สำหรับเก็บ Jig No. ของแถวที่ไม่มีการเลือก Checkbox เลย

            $rows.each(function () {
                const $currentRow = $(this);
                // หา Checkbox ทั้งหมดในแถวปัจจุบัน และนับจำนวน Checkbox ที่ถูกเลือก
                const $checkedCheckboxes = $currentRow.find('.check-box:checked');

                // ถ้าไม่มี Checkbox ใดๆ ถูกเลือกในแถวนี้เลย
                if ($checkedCheckboxes.length === 0) {
                    // ดึงค่า Jig No. ของแถวนี้
                    const jigNo = $currentRow.find('.jig-no').text().trim();
                    uncheckedRows.push(jigNo); // เพิ่ม Jig No. เข้าไปใน Array
                }
            });

            // แสดงผลลัพธ์
            if (uncheckedRows.length > 0) {
                console.log('--- Rows with no checkboxes checked ---');
                console.log('Jig No.s:', uncheckedRows);

                // คุณอาจจะแสดง alert หรือข้อความเตือนผู้ใช้ตรงนี้
                alert('Please select checkbox : ' + uncheckedRows.join(', '));
                return false;
            } else {
                console.log('ทุกแถวมีการเลือกเครื่องหมายถูกอย่างน้อยหนึ่งข้อแล้ว');
                return true;
                //alert('ทุกแถวมีการเลือกเครื่องหมายถูกอย่างน้อยหนึ่งข้อแล้ว');
            }
            //return uncheckedRows; // คืนค่า Array ของ Jig No.s ที่ไม่ได้เลือก
        } 

        $(document).ready(function () {

            var tbCRank = $('#tbCRank').DataTable();
            tbCRank.state.clear();

            var tbB2UpRank = $('#tbB2UpRank').DataTable();
            tbB2UpRank.state.clear();
            $("#txtActualDebug").datetimepicker({ format: 'D/M/YYYY' });
            bindDataRankC("c");

            bindDataRankB2Up("b2");
            $('body').on('click', '#btnConfirmationSheet', function () {

                if ($("#slModel").val() == "0") {
                    $("#slModel").focus()
                    alert("Please input model !");
                    return false;
                }

                if (!confirm("Are you sure ?")) {
                    return false;
                }
                var data = {
                    ControlNumber: $("#lbStockID").text(),
                    Department: "Debuded",
                    UsePlace: sessionStorage.Empno,
                    Model: moment().format('M/D/YYYY'),
                    CurrentStaus: $("#txtActualDebug").val(),
                    CreateBy: $("#txtTimeDebug").val(),
                };
                // console.log(data);
                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                URLAPI = "http://localhost:524633/";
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
                        //console.log('สร้างโพสต์ใหม่สำเร็จ:', data);
                    })
                    .catch(error => {
                        console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                    });


            });


            $('body').on('click', '#tabRankC', function () {
                // countData();
                bindDataRankC("c");

            });
            $('body').on('click', '#tabRankB2Up', function () {
                // countData();
                bindDataRankB2Up("b2");

            });
            $('body').on('click', '#btnCreateDocument', function () {
                var table = $('#tbCRank').DataTable();

                var rows_selected = table.column(0).checkboxes.selected();
                var listData = [];
                // Iterate over all selected checkboxes
                $.each(rows_selected, function (index, rowId) {
                    listData.push(rowId)
                });
                if (listData.length <= 0) {
                    alert("Please select label id !");
                    return false;
                }
                console.log("Selected Models:", selectedModels.stockId);
             
                setHeaderTable(selectedModels);
                setCheckBy();
                listDataTemp = [];
                $("#modalConfirmation").modal();
            });
            var listDataTemp = [];
            $('table.table').on('change', '.check-cell .check-box', function () {
                const $clickedCheckbox = $(this); // Checkbox ที่ถูกคลิก
                const $clickedTd = $clickedCheckbox.closest('td'); // เซลล์ td ที่มี Checkbox
                const $currentRow = $clickedTd.closest('tr'); // แถว tr ที่ถูกคลิก

                // 1. ดึงค่า Jig No.
                // สมมติว่า Jig No. อยู่ใน <td> ที่มี class 'jig-no' ในแถวเดียวกัน
                const jigNo = $currentRow.find('.jig-no').text().trim();

                // 2. ดึงค่าหัวข้อเช็ค (header text)
                // หาดัชนี (index) ของคอลัมน์ที่ถูกคลิก
                const columnIndex = $clickedTd.index();

                // หา TH ที่ตรงกับดัชนีคอลัมน์นั้นในแถว header
                const $headerTh = $('#tableHeaderRow').find('th').eq(columnIndex);
                const headerId = $headerTh.data('header-id'); // ดึงค่าจาก data-header-id
                let headerText = '';

                // ตรวจสอบว่าเป็น TH แนวตั้งที่มี class 'vertical-text' หรือไม่
                if ($headerTh.hasClass('vertical-text')) {
                    // ถ้าเป็นหัวข้อแนวตั้งที่มีหลายบรรทัด (มี divs ภายใน)
                    $headerTh.find('.line').each(function () {
                        headerText += $(this).text().trim() + ' '; // รวมข้อความจากทุกบรรทัด
                    });
                    headerText = headerText.trim(); // ลบช่องว่างท้ายๆ
                } else {
                    // ถ้าเป็นหัวข้อปกติ (ไม่มี .vertical-text class)
                    headerText = $headerTh.text().trim();
                }

                // 3. ดึงสถานะของ Checkbox
                var isChecked = $clickedCheckbox.is(':checked'); // true ถ้าถูกเลือก, false ถ้าไม่ได้เลือก

                // แสดงผลลัพธ์ใน Console (คุณสามารถนำไปประมวลผลต่อได้)
                //console.log('--- Checkbox Changed ---');
                //console.log('Jig No.:', jigNo);
                //console.log('Header Check:', headerText);
                //console.log('Header Check ID:', headerId);   // ID ของหัวข้อ
                //console.log('Checked Status:', isChecked.toString());


                var data = {
                    //"stockId": jigNo,      
                    //"controlNumber": "1", 
                    //"phase": "",           
                    //"type": "",            
                    //"topicId": headerId,         
                    //"result": isChecked,        
                    //"remark": ""  


                    "stockId": jigNo,
                    "controlNumber": "string",
                    "phase": "string",
                    "type": "string",
                    "topicId": headerId.toString(),
                    "result": isChecked.toString(),
                    "remark": "string"
                };


                listDataTemp.push(data);
                console.log("ก่อนลบ:", listDataTemp);
                if (isChecked.toString() == "false") {
                    listDataTemp = listDataTemp.filter(item => {
                        // เงื่อนไขที่คุณต้องการ 'ลบ' คือ item.result === 'false' && item.topicId === '102' && item.stockId === 'JIG-001'
                        // ดังนั้น เราจะ 'เก็บ' เฉพาะ item ที่ 'ไม่' ตรงตามเงื่อนไขนี้
                        return !(item.topicId === headerId.toString() && item.stockId === jigNo);
                    });
                }
                
                console.log("หลังลบ:", listDataTemp);


                 

                // กรองข้อมูล
                



               //console.log('listDataTemp',listDataTemp);
                // ตัวอย่างการนำข้อมูลไปใช้: ส่งข้อมูลไปเซิร์ฟเวอร์ด้วย AJAX
                /*
                $.ajax({
                    url: '/api/update-checkbox-status', // Endpoint ของ API ที่คุณจะส่งข้อมูลไป
                    method: 'POST', // หรือ PUT
                    data: {
                        jigNo: jigNo,
                        headerCheck: headerText,
                        isChecked: isChecked
                    },
                    success: function(response) {
                        console.log('Data updated successfully:', response);
                    },
                    error: function(error) {
                        console.error('Error updating data:', error);
                    }
                });
                */
            });
          

           

            $('body').on('click', '#btnPrepare', function () {



                if (!checkUncheckedRows()) // เรียกฟังก์ชันตรวจสอบเมื่อกดปุ่ม
                {
                    return false;
                }

        

                var dept = $("input[name='dept']:checked").val();

                if (dept == undefined) {
                    alert("Please select department !"); 
                    return false;
                }
                if ($("#txtUsePhase").val() =="") {
                    alert("Please select use place !");
                    $("#txtUsePhase").focus();
                    return false;
                }

                if (!confirm("Are you sure ?")) {
                    return false;
                }
                var multiData = {
                    "confirmationSheets": listDataTemp,
                    "confirmationCover": {
                        "controlNumber": "string",
                        "department": dept,
                        "usePlace": $("#txtUsePhase").val(),
                        "model": $("#lbModel").text(),
                        "currentStaus": "string",
                        "createBy": sessionStorage.Empno,
                        "approveNext": $("#slCheckBy").val()
                    }
                };
                console.log('multiData :', multiData);

                
                $('#modalConfirmation').loading({
                    theme: 'dark',
                    message: 'Please wait...',
                    start: true
                });
                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                //URLAPI = "http://localhost:5246/";
                fetch(URLAPI + 'Incoming/InsertTopicCheck', {
                    method: 'POST', // ระบุ Method เป็น POST
                    headers: {
                        'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                    },
                    body: JSON.stringify(multiData), // แปลง JavaScript object เป็น JSON string
                })
                    .then(response => {
                        if (!response.ok) {
                            throw new Error(`HTTP error! status: ${response.status}`);
                        }
                        return response.json();
                    })
                    .then(data => {
                        console.log('สร้างโพสต์ใหม่สำเร็จ:', data);
                      
                        $(':loading').loading('stop');
                        swal.fire({
                            title: "System notification message",
                            text: "Issue comfirmation sheet is compllete",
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
                                $('#modalConfirmation').modal('toggle');
                                bindDataRankC("c");
                            }
                        });
                       
                        
                    })
                    .catch(error => {
                        console.error('เกิดข้อผิดพลาดในการสร้างโพสต์:', error);
                        $('#modalConfirmation').modal('toggle');
                        $(':loading').loading('stop');
                    });
            });


            $('body').on('click', '#btnVerificationSheet', function () {
                if (tempPDF == "0") {
                    alert("Please select file Jig Verification Sheet");
                    return false;
                }


                if (!confirm("Are you sure ?")) {
                    return false;
                }

                var data = {
                    StockId: $("#lbStockID").text(),
                    OrderId: $("#lbOrderId").text(),
                    FileName: tempPDF,
                    CurrentStatus: "1",
                    CreateBy: sessionStorage.Empno,
                    ApproveNext: "",
                    
                };

                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                //URLAPI = "http://localhost:5246/";
                fetch(URLAPI + 'Incoming/AttachJigVerificationSheet', {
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
                        $(':loading').loading('stop');
                        swal.fire({
                            title: "System notification message",
                            text: "Issue comfirmation sheet is compllete",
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
                                bindDataRankB2Up("b2");
                                $("#staticBackdrop").modal('toggle');
                            }
                        });


                    })
                    .catch(error => {
                        console.error('AttachJigVerificationSheet :', error);
                        $(':loading').loading('stop');
                    });
            });
            
        });

        // Drawing Base64 
        var tempPDF = "0";
        var PDFProcess = {
            reduceResolutionPercent: 100,
            reduceResolution: function (val) { return ((val * this.reduceResolutionPercent) / 100); },
            checkFileExtension: function (element) {
                try {
                    var temp = element.value.split('.');
                    if (temp.length > 0)
                        if (element.accept.toUpperCase().indexOf(temp[temp.length - 1].toUpperCase()) !== -1)
                            return true;
                        else
                            return false;

                    else return false;
                } catch (ex) { return false; }
            },
            encodeImageFileAsURL: function (element) {
                if (this.checkFileExtension(element)) {
                    var Defer = $.Deferred();
                    var reader = new FileReader(); // load file
                    reader.onloadend = function () {
                        var img = new Image;
                        img.onload = function () {
                            Defer.resolve(this);
                        };
                        // img.src = reader.result;
                        tempPDF = reader.result;
                       
                        $(':loading').loading('stop');

                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .PDF');
                    $(':loading').loading('stop');

                }

            },
            imageToDataUri: function (img, width, height) {
                var canvas = document.createElement('canvas'), ctx = canvas.getContext('2d');
                canvas.width = width;
                canvas.height = height;
                ctx.drawImage(img, 0, 0, width, height);
                return canvas.toDataURL();
            }
        }
        function PDFLoad(myFileImage, imgObjId) {

            $('#staticBackdrop').loading({
                theme: 'dark',
                message: 'Please wait...',
                start: true
            });

            $.when(PDFProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess.imageToDataUri(Data, PDFProcess.reduceResolution(Data.width), PDFProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
    </script>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

  
    <h2><b class="fa fa-clock-o"></b><b>Create Document list </b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <b />

    <ul class="nav nav-tabs" role="tablist">
        <li id="tabNew" role="presentation" class="active"><a href="#rankC" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">Jig Rank C <label  id="lbCountRankC" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>
        <li id="tabMod" role="presentation"><a href="#rankB2Up" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Jig Rank B2 UP <label id="lbCountRankB2Up" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>

    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="rankC">
            <br />
            <button id="btnCreateDocument" type="button" class="btn btn-primary" style="font-size: 15px"><i class="fa fa-file"></i> Create Confirmation Sheet</button>
            <table id="tbCRank" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px; margin-top: 20px">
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
                        <th>Promised date</th>
                        <th>Response by</th>
                        <th>Receive by</th>
                        <th>Receive date</th>
                          <th>Judement Reason</th>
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
                        <th>Promised date</th>
                        <th>Response by</th>
                        <th>Receive by</th>
                        <th>Receive date</th>
                           <th>Judement Reason</th>
                    </tr>
                </thead>
            </table>
        </div>
        <div role="tabpanel" class="tab-pane" id="rankB2Up">
            <br />
            <table id="tbB2UpRank" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px; margin-top: 20px">
                <thead>
                    <tr>
                        <th style="width: 3%"></th>
                        <th class="test" style="width: 12%">Label ID</th>
                        <th style="width: 25%">Jig Name</th>
                        <th>Rev</th>
                        <th>Rank</th>
                        <th>Status</th>
                        <th style="width: 10%">Model</th>
                        <th>Promised date</th>
                        <th>Response by</th>
                        <th>Receive by</th>
                        <th>Receive date</th>
                           <th>Judement Reason</th>
                        <th></th>
                    </tr>
                    <tr>
                        <th style="width: 3%"></th>
                        <th class="test" style="width: 12%">Label ID</th>
                        <th style="width: 25%">Jig Name</th>
                        <th>Rev</th>
                        <th>Rank</th>
                        <th>Status</th>
                        <th style="width: 10%">Model</th>
                        <th>Promised date</th>
                        <th>Response by</th>
                        <th>Receive by</th>
                        <th>Receive date</th>
                           <th>Judement Reason</th>
                        <th></th>
                    </tr>
                </thead>
            </table>
        </div>

    </div>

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
                             Label ID :  <label id="lbStockID" style="font-size: 15px" class="col-md-12 text-lg-left">QC53885A02-23</label>

                            </div>
                            <div class="form-group">
                              Order ID : <label id="lbOrderId" style="font-size: 15px" class="col-md-12 text-lg-left">QC53885A02-23</label>
                                
                            </div>
                            <div class="form-group">
                                Jig Name :
                                <label id="lbJigName" style="font-size: 15px" class="col-md-12 text-lg-left">D93 PF UPPER GUIDE UNIT ASSY JIG	</label>

                            </div>
                            <br />
                            <br />
                            <br />
                            <br />
                            <div id="divRankC">
                                <label>RANK C</label>
                                <div class="form-group">
                                    <label style="font-size: 15px" class="col-md-12">PLEASE SELECT MODEL : </label>
                                    <div class="col-md-12 inputGroupContainer">
                                        <div class="input-group">
                                            <span class="input-group-addon"><i class="fa fa-file-pdf-o"></i></span>
                                            <select id="slModel" class="form-control form-control-sm" style="width: 300px">
                                                <option></option>
                                            </select>
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label style="font-size: 15px" class="col-md-12">USE PLACE : </label>
                                    <div class="col-md-12 inputGroupContainer">
                                        <div class="input-group">
                                            <span class="input-group-addon"><i class="fa fa-location-arrow"></i></span>
                                            <input id="txtUsePlace" type="text" class="form-control" style="width: 50%">
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label style="font-size: 15px" class="col-md-12">DEPARTMENT : </label>
                                    <div class="col-md-12 inputGroupContainer">
                                        <div class="input-group">
                                            <span class="input-group-addon"><i class="fa fa-home"></i></span>
                                            <select id="slDept" class="form-control form-control-sm" style="width: 300px">
                                                <option></option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group" style="margin-top: 200px">
                                    <label style="font-size: 15px" class="col-md-12">JIG&TOOL CONFIRMATION  SHEET PDE-028 : </label>
                                    <div class="col-md-12 inputGroupContainer">
                                        <div class="input-group">
                                            <button id="btnConfirmationSheet" class="btn btn-primary"><i class="fa fa-plus-circle"></i>Issue Document</button>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div id="divRankB2Up">
                                <label>RANK B2 UP</label>
                                <div class="form-group">
                                    <label style="font-size: 15px" class="col-md-12">JIG VERIFICATION SHEET MECHANIC & ELECTRIC JIG PDE-047 : </label>
                                    <div class="col-md-12 inputGroupContainer">
                                        <div class="input-group">
                                            <span class="input-group-addon"><i class="fa fa-file-pdf-o"></i></span>
                                            <input id="fileAttach" type="file" class="form-control" style="width: 50%" accept=".pdf" onchange="PDFLoad(this,'img');">
                                        </div>
                                        <div style="height: 8px"></div>
                                        <div class="input-group">
                                            <button id="btnVerificationSheet" type="button" class="btn btn-primary"><i class="fa fa-save"></i>Save Document</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>

            </div>
            <div class="modal-footer">
                <%-- <button id="btnDebuged" type="button" class="btn btn-primary"><i class="fa fa-check-circle-o"></i> Debug Finish</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>--%>
            </div>
        </div>

    </modal>


    <modal id="modalConfirmation" class="modal fade bd-example-modal-lg" data-backdrop="static" data-keyboard="false" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog" style="width: 95%">
            <div class="modal-content">
                <div class="modal-header">

                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12" style="text-align: center">
                            <label style="font-size: 25px">Jig&Tool Confirmation  Sheet Rank C</label>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12" style="text-align: right;display:none">
                            Control No.
                                <label style="font-size: 15px">CD92 25-02-0001</label>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-8" style="text-align: left">
                            <div class="col-md-12">
                                Dept. :
                                    <input type="radio" name="dept" value="pde-ht">
                                PDE-HT
                                        <input type="radio" name="dept" value="pde-ra">
                                PDE-RA
                                            <input type="radio" name="dept" value="pde-fa">
                                PDE-FA
                            </div>
                            <div class="col-md-12">
                                Use Place : <input type="text" id="txtUsePhase" />
                                               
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
                                        <button type="button" id="btnPrepare" class="btn btn-primary"><i class="fa fa-send-o"></i> Prepare</button>
                                    </td>
                                    <td>
     <select id="slCheckBy" class="form-control">
         <option>--- Please select ---</option>
         <option>--- Please select --- --- Please select ---</option>
         <option>--- Please select --- --- Please select ---</option>
     </select>
 </td>
                                    <td>
                                       <%-- <label id="lbApprove1">
                                            Mana<br />
                                            13-Sep-2024</label>--%></td>
                                </tr>

                            </table>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">Jig & Tool Inspection Control (ใส่เครื่องหมาย  <i class="fa fa-check"></i>= ผ่านการตรวจสอบ)</div>
                        <div class="col-md-12">
                            <table id="tbConfirmation" class="table table-bordered" style="font-size: 14px; vertical-align: middle">
                                <thead>
                                    <tr id="tableHeaderRow0">
                                        <th colspan="6"></th>
                                        <th style="text-align: center" colspan="4">ตรวจสอบทางด้านเครื่องกล</th>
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

            </div>

        </div>



    </modal>


</asp:Content>
