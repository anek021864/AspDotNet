<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="IssuePartRequest.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.IssuePartRequest" %>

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

    <script src="../../vendor/Datables/DataTables-1.10.18/js/jquery.dataTables.min.js"></script>
    <script src="../bower_components/Datables/DataTables-1.10.18/js/dataTables.bootstrap.min.js"></script>
    <script src="../bower_components/bootstrap-toggle-master/js/bootstrap-toggle.min.js"></script>

    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>

    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.html5.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.print.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/dataTables.buttons.min.js"></script>
    <script src=".../../vendor/Datables/Buttons-1.5.2/js/buttons.flash.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/jszip.min.js"></script>
    <link href="../../vendor/Datables/DataTables-1.10.18/css/dataTables.bootstrap.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.jqueryui.min.css" rel="stylesheet" />
    <script>

        function bindData() {

            var table = $('#tbApproveOrderSpare').DataTable({
                pageLength: -1,
                dom: "rtip",

                //columns: [
                //    //{
                //    //    data: null,
                //    //    defaultContent: '',
                //    //    className: 'select-checkbox',
                //    //    orderable: false
                //    //},
                //    { "data": "first_name" },
                //    { "data": "last_name" },
                //    { "data": "position" },
                //    { "data": "office" },
                //    { "data": "start_date" },
                //    { "data": "salary" }
                //],
                order: false,
                //select: {
                //    style: 'os',
                //    selector: 'td:first-child'
                //},

            });

            setCheckBy();
            setPayWC();

            setModel();
        }
        function update(dataRow) {
            setProcessEdit();
            var table = $('#tbApproveOrderSpare').DataTable();
            //var row = table.row.equal("#1");
            //var rowIndex = row.index();

            //alert(rowIndex);
            //// Delete the third row
            // table.rows(0).remove().draw();

            var rowIndexes = [];
            var rowsIndex;
            var partNo;
            var partName;
            var dim;
            var process;
            var qty;
            var unitPrice;
            var amount;
            var needDate;
            table.rows(function (idx, data, node) {
                if (data[0] == dataRow) {
                    rowsIndex = idx;
                    partNo = data[0];
                    partName = data[1];
                    dim = data[2];
                    process = data[3];
                    qty = data[4];
                    unitPrice = data[5];
                    amount = data[6];
                    needDate = data[7];


                }


            });
            $("#hiddenRowsNo").val(rowsIndex);
            $("#txtPartnoEdit").val(partNo);
            $("#txtPartnameEdit").val(partName);
            $("#txtDimEdit").val(dim);
            $("#selProcessEdit").val(process);
            $("#txtQtyEdit").val(qty);
            $("#txtUnitPriceEdit").val(unitPrice);
            $("#txtAmountEdit").val(amount);
            $("#txtNeedDateEdit").val(needDate);
            $("#modalEditPart").modal();
        }
        function _delete(dataRow) {

            if (!confirm("Are you sure !!")) {
                return false;
            }

            var table = $('#tbApproveOrderSpare').DataTable();
            //var row = table.row.equal("#1");
            //var rowIndex = row.index();

            //alert(rowIndex);
            //// Delete the third row
            // table.rows(0).remove().draw();

            var rowIndexes = [];
            var rowsIndex;

            table.rows(function (idx, data, node) {
                if (data[0] == dataRow) {
                    rowsIndex = idx

                }


            });
            table.rows(rowsIndex).remove().draw();
            setSubledger();
        }
        function validation() {
            //,
            //      $("#").val(),
            //      $("#").val(),
            //      $("#").val(),
            //      $("#").val(),
            //      $("#").val(),
            //      $("#").val(),
            //      $("#").val(),
            if ($("#selPayWC").val() == "0") {
                $("#selPayWC").focus();
                alert(" Please select Pay WC");
                return false;
            }
            if ($("#selProductGroup").val() == "0") {
                $("#selProductGroup").focus();
                alert(" Please select Production group");
                return false;
            }
            if ($("#selProductType").val() == "0") {
                $("#selProductType").focus();
                alert(" Please select production type");
                return false;
            }
            if ($("#txtPurpose").val() == "") {
                $("#txtPurpose").focus();
                alert(" Please input Purpose");
                return false;
            }

            if ($("#selModel").val() == "") {
                $("#selModel").focus();
                alert(" Please select model");
                return false;
            }

            if ($("#txtNeedDate").val() == "") {
                $("#txtNeedDate").focus();
                alert(" Please input need date");
                return false;
            }

            if ($("#txtPartno").val() == "") {
                $("#txtPartno").focus();
                alert(" Please input part no");
                return false;
            }
            if ($("#txtPartname").val() == "") {
                $("#txtPartname").focus();
                alert(" Please input part name");
                return false;
            }
            if ($("#txtDim").val() == "") {
                $("#txtDim").focus();
                alert(" Please input DIM");
                return false;
            }
            if ($("#checkboxSupplier").is(":checked").toString() != "false") {
                if ($("#selProcess").val() == "-") {
                    $("#selProcess").focus();
                    alert(" Please input process");
                    return false;
                }
            }
            if ($("#txtQty").val() == "") {
                $("#txtQty").focus();
                alert(" Please input qty");
                return false;
            }
            if ($("#txtUnitPrice").val() == "") {
                $("#txtUnitPrice").focus();
                alert(" Please input unit price");
                return false;
            }
            if ($("#txtAmount").val() == "") {
                $("#txtAmount").focus();
                alert(" Please input unit amount");
                return false;


                return true;
            }

            return true;
        }
        function validationCover() {


            if ($("#selPayWC").val() == "0") {
                $("#selPayWC").focus();
                alert(" Please select Pay WC");
                return false;
            }
            if ($("#selProductGroup").val() == "0") {
                $("#selProductGroup").focus();
                alert(" Please select Production group");
                return false;
            }
            if ($("#selProductType").val() == "0") {
                $("#selProductType").focus();
                alert(" Please select production type");
                return false;
            }
            if ($("#txtPurpose").val() == "") {
                $("#txtPurpose").focus();
                alert(" Please input Purpose");
                return false;
            }

            if ($("#selModel").val() == "") {
                $("#selModel").focus();
                alert(" Please select model");
                return false;
            }

            if ($("#txtNeedDate").val() == "") {
                $("#txtNeedDate").focus();
                alert(" Please input need date");
                return false;
            }
            if ($("#txtTell").val() == "") {
                $("#txtTell").focus();
                alert(" Please input tell");
                return false;
            }

            return true;
        }
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
                && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function sumCheck() {
            var sum = parseFloat($("#txtQty").val()) * parseFloat($("#txtUnitPrice").val());
            $("#txtAmount").val(sum.toFixed(2));
        }
        function sumCheckEdit() {
            var sum = parseFloat($("#txtQtyEdit").val()) * parseFloat($("#txtUnitPriceEdit").val());
            $("#txtAmountEdit").val(sum.toFixed(2));
        }
        function setProcess() {
            $("#selProcess").empty();
            $("#selProcess").append('<option value=' + "AL" + '>' + "AL" + '</option>');
            $("#selProcess").append('<option value=' + "AS" + '>' + "AS" + '</option>');
            $("#selProcess").append('<option value=' + "FC" + '>' + "FC" + '</option>');
            $("#selProcess").append('<option value=' + "LX" + '>' + "LX" + '</option>');
            $("#selProcess").append('<option value=' + "MO" + '>' + "MO" + '</option>');
            $("#selProcess").append('<option value=' + "PG" + '>' + "PG" + '</option>');
            $("#selProcess").append('<option value=' + "PX" + '>' + "PX" + '</option>');
            $("#selProcess").append('<option value=' + "SP" + '>' + "SP" + '</option>');
            $("#selProcess").append('<option value=' + "-" + '>' + "-" + '</option>');
        }

        function setProcessEdit() {
            $("#selProcessEdit").empty();
            $("#selProcessEdit").append('<option value=' + "AL" + '>' + "AL" + '</option>');
            $("#selProcessEdit").append('<option value=' + "AS" + '>' + "AS" + '</option>');
            $("#selProcessEdit").append('<option value=' + "FC" + '>' + "FC" + '</option>');
            $("#selProcessEdit").append('<option value=' + "LX" + '>' + "LX" + '</option>');
            $("#selProcessEdit").append('<option value=' + "MO" + '>' + "MO" + '</option>');
            $("#selProcessEdit").append('<option value=' + "PG" + '>' + "PG" + '</option>');
            $("#selProcessEdit").append('<option value=' + "PX" + '>' + "PX" + '</option>');
            $("#selProcessEdit").append('<option value=' + "SP" + '>' + "SP" + '</option>');
            $("#selProcessEdit").append('<option value=' + "-" + '>' + "-" + '</option>');
        }
        function setProductGroup() {
            $("#selProductGroup").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "IssuePartRequest.aspx/AjaxGetProductGroup",
                data: '{PayWC: "' + $("#selPayWC").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#selProductGroup").append('<option value=' + "0" + '>' + "-- Please select -- " + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#selProductGroup").append('<option value=' + value.PRODUCT_GROUP_ID + '>' + value.PRODUCT_GROUP_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });

        }

        function setPayWC() {
            $("#selPayWC").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "IssuePartRequest.aspx/AjaxGetRequestPay",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#selPayWC").append('<option value=' + "0" + '>' + "-- Please select -- " + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#selPayWC").append('<option value=' + value.PAY_WC + '>' + value.PAY_WC + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });

        }

        function setRequestType() {
            $("#selProductType").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "IssuePartRequest.aspx/AjaxGetRequestType",
                data: '{ProductionGroup: "' + $("#selProductGroup").val() + '",PayWC: "' + $("#selPayWC").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#selProductType").append('<option value=' + "0" + '>' + "-- Please select -- " + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#selProductType").append('<option value=' + value.TYPE_ID + '>' + value.TYPE_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });



        }

        function setCheckBy() {


            var dep = sessionStorage.Depcode;
            var _data;
            $("#selCheckBy").empty();
            $.ajax({
                type: "POST",
                url: "IssuePartRequest.aspx/AjaxGetCheckBy",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#selCheckBy").append('<option value=' + "0" + '>' + "-- Please select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#selCheckBy").append('<option value=' + value.EMPNO + '>' + (value.FIRST_NAME).toUpperCase() + " &nbsp&nbsp;" + (value.LAST_NAME).toUpperCase() + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
        }

        function setModel() {
            $("#selModel").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "IssuePartRequest.aspx/AjaxGetGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#selModel").append('<option value=' + "0" + '>' + "-- Please select -- " + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#selModel").append('<option value=' + value.MODEL_ID + '>' + value.MODEL_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });

        }
        function setSubledger() {

            var table = $('#tbApproveOrderSpare').DataTable();
            var data = table.data();

            var sumPrice = 0;
            if (data.length > 0) {
                for (var i = 0; i < data.length; i++) {
                    sumPrice += parseFloat(data[i][6]);
                }
            }

            //if (sumPrice >= 20000) {

            //    alert("ยออเงินเกิน 20,000 บาท ไม่สามารถ Request ได้");
            //    return false;
            //}
            var payWC = $("#selPayWC").val();
            var productGroup = $("#selProductGroup").val();
            var requestType = $("#selProductType").val();
            $("#txtSumAmount").val(sumPrice);

            var tempData1 = {};
            $.extend(tempData1, {
                PAY_WC: $("#selPayWC").val(),
                PRODUCT_GROUP_ID: $("#selProductGroup").val(),
                TYPE_ID: $("#selProductType").val(),
                AMOUNT: sumPrice
            });


            $.ajax({
                type: "POST",
                url: "IssuePartRequest.aspx/AjaxGetSubledger",
                data: "{PropertyCoverPartRequest: " + JSON.stringify(tempData1) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {

                },
                success: function (response) {
                    $("#txtSubledger").val(response.d);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    alert(errorThrown);
                }
            });



        }
        function requestPart() {


            var listData = [];


            var table = $('#tbApproveOrderSpare').DataTable();
            var data = table.data();


            if (data.length > 0) {
                for (var i = 0; i < data.length; i++) {
                    var tempData = {};

                    $.extend(tempData, {
                        REQUEST_ID: parseInt(i) + 1,
                        PART_NO: (data[i][0]),
                        PART_NAME: (data[i][1]),
                        DIM: (data[i][2]),
                        PROCESS: (data[i][3]),
                        QTY: (data[i][4]),
                        UNIT_PRICE: (data[i][5]),
                        AMOUNT: (data[i][6]),

                    });
                    listData.push(tempData)
                }
                //let checkboxes = document.querySelectorAll('input[name ="checkbox"]');

                let checkboxes = document.getElementsByName("checkbox");

                let values = [];
                var strCheckbox = "";
                for (let i = 0; i < checkboxes.length; i++) {
                    if (checkboxes[i].checked) {
                        values.push(checkboxes[i].value);
                        strCheckbox += checkboxes[i].value + ",";
                    }
                }

                var tempData1 = {};
                var amount = parseFloat($("#txtSumAmount").val());
                $.extend(tempData1, {
                    PAY_WC: $("#selPayWC").val(),
                    PRODUCT_GROUP_ID: $("#selProductGroup").val(),
                    TYPE_ID: $("#selProductType").val(),
                    SUBLEDGER: $("#txtSubledger").val(),
                    SUPP_ID: $("#checkboxSupplier").is(":checked"),
                    PURPOSE: $("#txtPurpose").val(),
                    RECEIVE_PART_ID: "",
                    PREPARE_BY: sessionStorage.Empno,
                    CHECK_BY: $("#selCheckBy").val(),
                    DISTRIBUTION: strCheckbox,
                    NEED_DATE: $("#txtNeedDate").val(),
                    MODEL: $("#selModel").val(),
                    _AMOUNT: amount,
                    TELL: $("#txtTell").val()

                });


                $.ajax({
                    type: "POST",
                    url: "IssuePartRequest.aspx/AjaxSetRequestPart",
                    data: "{ListPropertyPartRequest: " + JSON.stringify(listData) + ",PropertyCoverPartRequest: " + JSON.stringify(tempData1) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    beforeSend: function () {

                    },
                    success: function (response) {
                        _data = response.d
                        if (_data == "true") {

                            alert("Request completed.");

                            window.location = "../../View/Order/IssuePartRequest.aspx";
                        }
                        else {
                            alert(_data);
                        }

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                    }
                });


            }
            else {
                alert("Please input part list");
            }
        }
        $(document).ready(function () {
            $(function () {
                $("#txtNeedDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtNeedDateEdit").datetimepicker({ format: 'YYYY-MM-DD' });

            });

            bindData();
            $('body').on('click', '#addRow', function () {
                if (!validationCover()) {
                    return false;
                }
                setProcess();
                if ($("#checkboxSupplier").is(":checked").toString() == "false") {
                    $("#selProcess").val("-");
                    $("#divProcess").css("display", "none");
                }
                else {
                    $("#divProcess").css("display", "block");
                }
                $("#modalAddPart").modal();
            });
            $('body').on('click', '#savePart', function () {
                if (!validation()) {

                }
                else {

                    var CheckReplete = false;
                    var table = $('#tbApproveOrderSpare').DataTable();
                    var data = table.data();

                    var sumPrice = 0;
                    var sumlist = 0;
                    if (data.length > 0) {
                        for (var i = 0; i < data.length; i++) {
                            sumPrice += parseInt(data[i][6]);
                            sumlist++;
                        }
                    }

                    if (sumlist >= 18) {
                        alert("You cannot add more than 19 rows.");
                        return false;
                    }


                    sumPrice += parseFloat($("#txtAmount").val());
                    // alert(sumPrice);

                    //if ($("#selProductType").val() != "1") {
                    //    if (sumPrice >= 10000) {
                    //        alert("ยอดเงินเกิน 10,000 บาท ไม่สามารถ Request ได้");
                    //        return false;
                    //    }
                    //}
                    for (var i = 0; i < data.length; i++) {
                        if (data[i][0] == $('#txtPartno').val()) {
                            CheckReplete = true;
                        }
                    }
                    if (!CheckReplete) {
                        var t = $('#tbApproveOrderSpare').DataTable();
                        t.row.add([
                            $("#txtPartno").val(),
                            $("#txtPartname").val(),
                            $("#txtDim").val(),
                            $("#selProcess").val(),
                            $("#txtQty").val(),
                            $("#txtUnitPrice").val(),
                            $("#txtAmount").val(),

                            "<button type='button' class='btn btn-primary btn-xs' onclick='update(" + '"' + $("#txtPartno").val() + '"' + ");' ><i class='fa fa-check'></i> Edit</button>&nbsp;<button type='button' class='btn btn-danger btn-xs' onclick='_delete(" + '"' + $("#txtPartno").val() + '"' + ");' ><i class='fa fa-trash'></i> delete</button>"


                        ]).draw();
                    }
                    else {
                        alert("already exist !!!");
                    }
                }

                setSubledger();

            });
            $('body').on('click', '#updatePart', function () {
                if (confirm("Are you sure")) {


                    var table = $('#tbApproveOrderSpare').DataTable();
                    var row = table.row(parseInt($("#hiddenRowsNo").val()));

                    // Update the values of the cells in the row
                    row.data([
                        $("#txtPartnoEdit").val(),
                        $("#txtPartnameEdit").val(),
                        $("#txtDimEdit").val(),
                        $("#selProcessEdit").val(),
                        $("#txtQtyEdit").val(),
                        $("#txtUnitPriceEdit").val(),
                        $("#txtAmountEdit").val(),

                        "<button type='button' class='btn btn-primary btn-xs' onclick='update(" + '"' + $("#txtPartnoEdit").val() + '"' + ");' ><i class='fa fa-check'></i> Edit</button>&nbsp;<button type='button' class='btn btn-danger btn-xs' onclick='_delete(" + '"' + $("#txtPartnoEdit").val() + '"' + ");' ><i class='fa fa-trash'></i> delete</button>"

                    ]);

                    // Redraw the table to display the changes
                    table.draw();
                    $("#modalEditPart").modal('toggle');

                    setSubledger();


                }
            });
            $('body').on('click', '#btnPrepare', function () {


                if ($("#txtSubledger").val() == "") {
                    $("#txtSubledger").focus();
                    alert(" Please input subledger");
                    return false;
                }
                if ($("#selCheckBy").val() == "0") {
                    $("#selCheckBy").focus();
                    alert(" Please select  check by");
                    return false;
                }
                if (!confirm("Are you sure !!!")) {
                    return false;
                }
                var table = $('#tbApproveOrderSpare').DataTable();
                var data = table.data();

                var sumPrice = 0;
                if (data.length > 0) {
                    for (var i = 0; i < data.length; i++) {
                        sumPrice += parseInt(data[i][6]);
                    }
                }

                var amount = parseFloat($("#txtSumAmount").val()) / 1000;

                var tempData = {};
                $.extend(tempData, {

                    SUBLEDGER: ($("#txtSubledger").val()),
                    AMOUNT: (amount),
                    DELDATE: ($("#txtNeedDate").val()),
                    DESIGN_COST: ("0"),
                    TYPE: ("PDE-RA"),
                    PAY: $("#selPayWC").val()


                });

                $.ajax({
                    type: "POST",
                    url: "NewOrder.aspx/AjaxCheckBudgetNewDesign",
                    data: "{NewOrder: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {

                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {
                        var _data = response.d;
                        //_data = $.parseJSON(_data);
                        $("#modalMsgLoading").modal('toggle');
                        if (_data == "OK") {
                            requestPart();
                        }
                        else if (_data == "NG") {
                            swal.fire({
                                title: "System notification message",
                                text: "Budget ในการสั่งซื้อหมดแล้ว กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
                                icon: "warning",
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

                                }
                            }); 
                            
                            return false;
                        }
                        else {
                            swal.fire({
                                title: "System notification message",
                                text: "ยังไม่ได้ตั้ง Budget ในการสั่งซื้อ กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
                                icon: "warning",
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

                                }
                            }); 
                            return false;
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                    }
                });





            });
            $("#selPayWC").change(function () {
                setProductGroup();
                $("#txtSubledger").val("");
                // setSubledger();

            });
            $("#selProductGroup").change(function () {
                setRequestType();
                $("#txtSubledger").val("");
                // setSubledger();
            });
            $("#selProductType").change(function () {
                $("#txtSubledger").val("");
                setSubledger();

            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="row" style="border: double 1px #808080; padding: 5px">
        <div class="col-md-6">
        </div>

        <div class="col-md-6">
            <table style="width: 100%; font-size: 13px; font-weight: bold" class="table table-bordered table-responsive">
                <tr>
                    <th style="width: 25%">Approve2</th>
                    <th style="width: 25%">Approve1</th>
                    <th style="width: 25%">Check</th>
                    <th style="width: 25%">Prepare</th>
                </tr>
                <tr>
                    <td></td>
                    <td></td>
                    <td>
                        <select id="selCheckBy" class="form-control">
                            <option>-- Select --</option>
                        </select>
                    </td>
                    <td>
                        <button type="button" id="btnPrepare" class="btn btn-primary">&nbsp;&nbsp;<i class="fa fa-save"></i> Prepare &nbsp;&nbsp;</button>
                    </td>
                </tr>
            </table>
        </div>
    </div>

    <div class="row" style="border: double 1px #808080; padding: 5px">
        <div>
            <h4>Step 1</h4>
        </div>
        <div class="col-md-6">
            <div class="form-group row" style="text-align: right">
                <label for="staticEmail" class="col-sm-3 col-form-label">Pay WC :</label>
                <div class="col-sm-3">
                    <select id="selPayWC" class="form-control">
                        <option>-- Select --</option>
                    </select>
                </div>
            </div>
            <div class="form-group row" style="text-align: right">
                <label for="inputPassword" class="col-sm-3 col-form-label">Product Group :</label>
                <div class="col-sm-4">
                    <select id="selProductGroup" class="form-control">
                        <option>-- Select --</option>
                    </select>
                </div>
            </div>
            <div class="form-group row" style="text-align: right">
                <label for="inputPassword" class="col-sm-3 col-form-label">Type :</label>
                <div class="col-sm-4">
                    <select id="selProductType" class="form-control">
                        <option>-- Select --</option>
                    </select>
                </div>
            </div>
            <div class="form-group row" style="text-align: right">
                <label for="inputPassword" class="col-sm-3 col-form-label">Purpose :</label>
                <div class="col-sm-9">
                    <textarea id="txtPurpose" rows="5" class="form-control"></textarea>
                </div>
            </div>

        </div>
        <div class="col-md-6">
            <div class="form-group row" style="text-align: right">
                <label for="staticEmail" class="col-sm-3 col-form-label">Supplier :</label>
                <div class="col-sm-1">
                    <input type="checkbox" name="supplier" id="checkboxSupplier" class="checkbox checkbox-inline" />
                </div>
            </div>

            <div class="form-group row" style="text-align: right">
                <label for="staticEmail" class="col-sm-3 col-form-label">Model :</label>
                <div class="col-sm-5">
                    <select id="selModel" class="form-control">
                        <option>-- Select --</option>
                    </select>
                </div>
            </div>
            <div class="form-group row" style="text-align: right">
                <label for="inputPassword" class="col-sm-3 col-form-label">Need date :</label>
                <div class="col-sm-5">
                    <input id="txtNeedDate" type="text" class="form-control" />
                </div>
            </div>

            <div class="form-group row" style="text-align: right">
                <label for="inputPassword" class="col-sm-3 col-form-label">Tel :</label>
                <div class="col-sm-5">
                    <input id="txtTell" type="text" class="form-control" />
                </div>
            </div>

        </div>


    </div>

    <div class="row" style="border: double 1px #808080; padding: 5px">
        <div>
            <h4>Step 2</h4>
        </div>
        <div class="col-md-2">
            <div class="form-group row" style="text-align: right">

                <div class="col-sm-2">
                    <button type="button" id="addRow" class="btn btn-primary"><i class="fa fa-plus-circle"></i>Add Part  </button>
                </div>
            </div>

        </div>
        <div class="col-md-4">
            <div class="form-group row" style="text-align: right">
                <label for="staticEmail" class="col-sm-3 col-form-label">Subledger :</label>
                <div class="col-sm-5">
                    <input id="txtSubledger" readonly type="text" class="form-control" />
                </div>
            </div>

        </div>
        <div class="col-md-4">
            <div class="form-group row" style="text-align: right">
                <label for="staticEmail" class="col-sm-3 col-form-label">Amount :</label>
                <div class="col-sm-5">
                    <input id="txtSumAmount" readonly type="text" class="form-control" />
                </div>
            </div>
        </div>
        <div class="col-md-12">



            <%--<button type="button" id="addRow3">add8888</button>--%>
            <table id="tbApproveOrderSpare" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
                <thead>
                    <tr>

                        <th>Part No </th>
                        <th>Part Name</th>
                        <th>Dim</th>
                        <th>Process</th>
                        <th>Qty</th>
                        <th>Unit Price[THB]</th>
                        <th>Sum Price[THB]</th>
                        <%--<th>Need date</th>--%>
                        <th style="width: 10%"></th>
                    </tr>

                </thead>


            </table>

        </div>

    </div>


    <div class="row" style="border: double 1px #808080; padding: 5px">
        <div class="col-md-12">
            <h4>Distribution</h4>
        </div>
        <div class="col-md-2">
            <div class="form-check">
                <input type="checkbox" value="PAD-HT" class="form-check-input" name="checkbox" id="checkboxPAD-HT">
                <label class="form-check-label" for="exampleCheck1">PAD-HT</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="PAD-RA" name="checkbox" class="form-check-input" id="checkboxPAD-RA">
                <label class="form-check-label" for="exampleCheck1">PAD-RA</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="PC" name="checkbox" class="form-check-input" id="checkboxPC">
                <label class="form-check-label" for="exampleCheck1">PC</label>
            </div>
        </div>
        <div class="col-md-2">
            <div class="form-check">
                <input type="checkbox" value="ITC-HT" class="form-check-input" name="checkbox" id="checkboxITC-HT">
                <label class="form-check-label" for="exampleCheck1">ITC-HT</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="ITC-RA" class="form-check-input" name="checkbox" id="checkboxITC-RA">
                <label class="form-check-label" for="exampleCheck1">ITC-RA</label>
            </div>

        </div>
        <div class="col-md-2">
            <div class="form-check">
                <input type="checkbox" value="DBC-HT" class="form-check-input" name="checkbox" id="checkboxDBC-HT">
                <label class="form-check-label" for="exampleCheck1">DBC-HT</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="DBC-RA" class="form-check-input" name="checkbox" id="checkboxDBC-RA">
                <label class="form-check-label" for="exampleCheck1">DBC-RA</label>
            </div>
        </div>
        <div class="col-md-2">
            <div class="form-check">
                <input type="checkbox" value="PUR-1" class="form-check-input" name="checkbox" id="checkboxPUR-1">
                <label class="form-check-label" for="exampleCheck1">PUR-1</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="PUR-2" class="form-check-input" name="checkbox" id="checkboxPUR-2">
                <label class="form-check-label" for="exampleCheck1">PUR-2</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="PUR-3" class="form-check-input" name="checkbox" id="checkboxPUR-3">
                <label class="form-check-label" for="exampleCheck1">PUR-3</label>
            </div>
        </div>
        <div class="col-md-2">
            <div class="form-check">
                <input type="checkbox" value="MO-HT" class="form-check-input" name="checkbox" id="checkboxMO-HT">
                <label class="form-check-label" for="exampleCheck1">MO-HT</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="MO-RA" class="form-check-input" name="checkbox" id="checkboxMO-RA">
                <label class="form-check-label" for="exampleCheck1">MO-RA</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="OTHER" class="form-check-input" name="checkbox" id="checkboxOTHER">
                <label class="form-check-label" for="exampleCheck1">OTHER</label>
            </div>

        </div>
        <div class="col-md-2">
            <div class="form-check">
                <input type="checkbox" value="MFG1-HT" class="form-check-input" name="checkbox" id="checkboxMFG1-HT">
                <label class="form-check-label" for="exampleCheck1">MFG1-HT</label>
            </div>
            <div class="form-check">
                <input type="checkbox" value="MFG1-RA" class="form-check-input" name="checkbox" id="checkboxMFG1-RA">
                <label class="form-check-label" for="exampleCheck1">MFG1-RA</label>
            </div>

        </div>
    </div>



    <div id="modalAddPart" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>



                </div>

                <div class="modal-body">

                    <div class="row">
                        <div class="col-md-12">
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">PART NO :</label>
                                <div class="col-sm-7">
                                    <input id="txtPartno" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="staticEmail" class="col-sm-3 col-form-label">PART NAME :</label>
                                <div class="col-sm-9">
                                    <input id="txtPartname" type="text" class="form-control" />
                                </div>
                            </div>

                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">DIM :</label>
                                <div class="col-sm-4">
                                    <input id="txtDim" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" id="divProcess" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">PROCESS :</label>
                                <div class="col-sm-5">
                                    <%--<input id="txtProcess" type="text" class="form-control" />--%>
                                    <select class="form-control" id="selProcess"></select>
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">Q'TY :</label>
                                <div class="col-sm-3">
                                    <input id="txtQty" onkeyup="sumCheck(event);" onkeypress="return isNumberKey(event)" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">UNIT PRICE [THB]:</label>
                                <div class="col-sm-4">
                                    <input id="txtUnitPrice" onkeypress="return isNumberKey(event)" onkeyup="sumCheck(event);" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">AMOUNT [THB]:</label>
                                <div class="col-sm-4">
                                    <input id="txtAmount" readonly type="text" class="form-control" />
                                </div>
                            </div>


                        </div>



                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" id="savePart" class="btn btn-primary"><i class="fa fa-save"></i>Add to list</button>
                </div>
            </div>
        </div>
    </div>

    <div id="modalEditPart" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>



                </div>

                <div class="modal-body">

                    <div class="row">
                        <div class="col-md-12">
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">PART NO :</label>
                                <div class="col-sm-7">
                                    <input type="hidden" id="hiddenRowsNo" />
                                    <input id="txtPartnoEdit" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="staticEmail" class="col-sm-3 col-form-label">PART NAME :</label>
                                <div class="col-sm-9">
                                    <input id="txtPartnameEdit" type="text" class="form-control" />
                                </div>
                            </div>

                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">DIM :</label>
                                <div class="col-sm-4">
                                    <input id="txtDimEdit" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">PROCESS :</label>
                                <div class="col-sm-5">
                                    <%--<input id="txtProcessEdit" type="text" class="form-control" />--%>
                                    <select class="form-control" id="selProcessEdit"></select>
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">Q'TY :</label>
                                <div class="col-sm-3">
                                    <input id="txtQtyEdit" onkeyup="sumCheckEdit(event);" onkeypress="return isNumberKey(event)" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">UNIT PRICE [THB]:</label>
                                <div class="col-sm-4">
                                    <input id="txtUnitPriceEdit" onkeypress="return isNumberKey(event)" onkeyup="sumCheckEdit(event);" type="text" class="form-control" />
                                </div>
                            </div>
                            <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">AMOUNT [THB]:</label>
                                <div class="col-sm-4">
                                    <input id="txtAmountEdit" readonly type="text" class="form-control" />
                                </div>
                            </div>
                            <%--   <div class="form-group row" style="text-align: right">
                                <label for="inputPassword" class="col-sm-3 col-form-label">NEED DATE :</label>
                                <div class="col-sm-5">
                                    <input id="txtNeedDateEdit" type="text" class="form-control" />
                                </div>
                            </div>--%>
                        </div>



                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" id="updatePart" class="btn btn-primary"><i class="fa fa-save"></i>Update</button>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
