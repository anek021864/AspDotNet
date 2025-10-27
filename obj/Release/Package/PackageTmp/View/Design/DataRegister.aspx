<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="DataRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.DataRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />

    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/imgLiquid-min.js"></script>
    <script type="text/javascript" charset="utf-8">

        function downloadDesignSpecSheet(FileName) {
            var url = "";
            var url = "../../content/FileDesignSpecSheet/" + FileName;
            window.open(url);

        }

        function downloadRequestSpecSheet(FileName) {
            var url = "";
            var url = "../../content/FileReqSpecSheet/" + FileName;
            window.open(url);
        }
        function downloadDesignReview(FileName) {
            var url = "";
            url = "../../content/FileDesignReview/" + FileName;
            window.open(url);
        }

        function downloadFileInspection(FileName) {
            var file = "../../content/FileInspection/" + FileName + "";
            window.open(file);
        }

        function downloadFileEstCost(FileName) {
            var file = "../../content/FileEstCost/" + FileName + "";
            window.open(file);
        }
        var CountNo = 0;
        function JSONToCSVConvertor(JSONData, ReportTitle, ShowLabel) {
            //If JSONData is not an object then JSON.parse will parse the JSON string in an Object
            var arrData = typeof JSONData != 'object' ? JSON.parse(JSONData) : JSONData;

            var CSV = '';
            //Set Report title in first row or line

            CSV += ReportTitle + '\r\n\n';

            //This condition will generate the Label/Header
            if (ShowLabel) {
                var row = "";

                //This loop will extract the label from 1st index of on array
                for (var index in arrData[0]) {
                    if (index == "__type") {
                        index = "";
                    }
                    //Now convert each value to string and comma-seprated
                    row += index + ',';
                }

                row = row.slice(0, -1);

                //append Label row with line break
                CSV += row + '\r\n';
            }

            //1st loop is to extract each row
            for (var i = 0; i < arrData.length; i++) {
                var row = "";

                //2nd loop will extract each column and convert it in string comma-seprated
                for (var index in arrData[i]) {
                    if (index == "ORDER_DATE") {
                        var mydate = new Date(parseInt(arrData[i][index].replace("/Date(", "").replace(")/", ""), 10));
                        if (moment(mydate).format() == "0001-01-01T07:00:00+07:00")
                            arrData[i][index] = '-'
                        arrData[i][index] = moment(mydate).format('DD-MM-YYYY HH:mm:ss');
                    }
                    else if (index == "__type") {
                        arrData[i][index] = "";
                    }
                    row += '"' + arrData[i][index] + '",';
                }

                row.slice(0, row.length - 1);

                //add a line break after each row
                CSV += row + '\r\n';
            }

            if (CSV == '') {
                alert("Invalid data");
                return;
            }

            //Generate a file name
            var fileName = "DataRegister";
            //this will remove the blank-spaces from the title and replace it with an underscore
            fileName += ReportTitle.replace(/ /g, "_");

            var blob = new Blob([CSV], { type: "text/csv;charset=utf-8;" });

            if (navigator.msSaveBlob) { // IE 10+
                navigator.msSaveBlob(blob, fileName + ".csv")
            } else {
                var link = document.createElement("a");
                if (link.download !== undefined) { // feature detection
                    // Browsers that support HTML5 download attribute
                    var url = URL.createObjectURL(blob);
                    link.setAttribute("href", url);
                    link.setAttribute("download", fileName + ".csv");
                    link.style = "visibility:hidden";
                    document.body.appendChild(link);
                    link.click();
                    document.body.removeChild(link);
                }
            }
        }
        function downloadDrawing(Path) {
            if (Path != "null") {
                window.open(Path);

            }
            else {
                toastr.error("ยังไม่มี Drawing ครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        }
        function getDataRegisterJig() {
            var _data;
            $.ajax({
                type: "POST",
                url: "DataRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }




        function SeeMore(JigCode) {
            var DataJig;
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + JigCode + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (_data[0]["TYPE_REGISTER"] == "ECN") {

                        setModelECN();
                        $("#ddlModelECN").val(_data[0]["MODEL"]);
                        $("#txtJigCodeECN").val(_data[0]["JIG_CODE"]);
                        $("#txtJigNameECN").val(_data[0]["JIG_NAME"]);
                        $("#txtRankECN").val(_data[0]["JIGRANK"]);
                        $("#txtRevECN").val(_data[0]["REV"]);
                        setDesignerECN(_data[0]["CODE_DESIGNER"]);


                        setModifierECN();
                        setWCECN();
                        setDepECN($("#ddlWCECN").val());
                        $("#ddlECNCatgory").val(_data[0]["ECN_CATGORY"]);
                        $("#txtEcnDesignTime").val(_data[0]["ECN_DESIGN_TIME"]);
                        $("#txt3DECN").val(_data[0]["COST3D"]);
                        $("#txt2DECN").val(_data[0]["COST2D"]);
                        $("#txtEcnDesignCost").val(_data[0]["ECN_DESIGN_COST"]);
                        $("#txtReasonECN").val(_data[0]["REASON_ECN"]);
                        setSendingCheckECN("");
                        $("#ddlModifyByECN").val(_data[0]["MODIFIER"]);


                        $("#txtCommentECN").val(_data[0]["REMARKCENTER"]);
                        $("#modalResECN").modal();
                        $("#detail_jig_ECN").css("display", "block");
                        //  $("#jsGrid").css("display", "none");
                    }
                    else if (_data[0]["TYPE_REGISTER"] == "NewDesign") {
                        setModel();
                        setRevision();
                        setDesigner(_data[0]["CODE_DESIGNER"]);
                        setWC();
                        setDep($("#ddlWC").val());
                        // setSendingCheck();

                        $("#ddlModel").val(_data[0]["MODEL"]);
                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtRev").val(_data[0]["REV"]);

                        $("#ddlDesigner").val(_data[0]["REV"]);

                        $("#ddlRank").val(_data[0]["JIGRANK"]);
                        $("#ddlJigType").val(_data[0]["JIGTYPE"]);
                        $("#ddlMain").val(_data[0]["JIG_COMBO"]);
                        $("#ddlTypeOfProduct").val(_data[0]["TYPE_PRODUCT"]);
                        $("#ddlTypeOfAttach").val(_data[0]["TYPE_ATTACH"]);
                        $("#txtDesignTime").val(_data[0]["DESIGN_TIME"]);
                        $("#txt3D").val(_data[0]["COST3D"]);
                        $("#txt2D").val(_data[0]["COST2D"]);
                        $("#txtESTCost").val(_data[0]["DESIGN_COST"]);
                        $("#ddlPhaseRequest").val(_data[0]["PHASE_REQUEST"]);
                        $("#txtReason").val(_data[0]["REASON_REQUEST"]);
                        $("#txtComment").val(_data[0]["REMARKCENTER"]);
                        $("#txtJ3").val(_data[0]["DT_J3CHECK"]);
                        $("#txtJ4").val(_data[0]["DT_J4CHECK"]);
                        $("#txtM1").val(_data[0]["DT_M1CHECK"]);

                        var allDesignTime = parseFloat($("#txtDesignTime").val()) + parseFloat($("#txtJ3").val())
                            + parseFloat($("#txtJ4").val())
                            + parseFloat($("#txtM1").val());
                        $("#lbDesignTime").text("Design time: "+allDesignTime+" Min");


                        $("#detail_jig").css("display", "block");
                        //$("#jsGrid").css("display", "none");

                        $("#modalRes").modal();
                    }
                    else {
                        alert("No data !!!");
                    }



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



        }

        function setModel() {
            $("#ddlModel").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModel").append('<option value=' + value.MODEL_NAME + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setWC() {
            $("#ddlDep").empty();
            $("#ddlWC").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlWC").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

                    });
                    $("#ddlWC").val(sessionStorage.WC);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDep(WC) {

            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDepartment",
                data: '{Department: "' + WC + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $.each(_data, function (_data, value) {
                        $("#ddlDep").append('<option value=' + value.DEPT_CODE + '>' + value.DEPT_ABB_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setRevision() {
            $("#ddlRev").empty();
            $("#ddlRev").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            for (var i = 0; i < 100; i++) {
                $("#ddlRev").append('<option value=' + numeral(i).format('00') + '>' + numeral(i).format('00') + '</option>');
            }

        }
        function setDesigner(EmpNo) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesigner").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesigner").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                    $("#ddlDesigner").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }



        function setModelECN() {
            $("#ddlModelECN").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModelECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModelECN").append('<option value=' + value.MODEL_NAME + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheckECN() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlSendingCheckECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheckECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheckECN").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDesignerECN(EmpNo) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesignerECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesignerECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesignerECN").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });

                    $("#ddlDesignerECN").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModifierECN() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlModifyByECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModifyByECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlModifyByECN").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setWCECN() {
            $("#ddlDepECN").empty();
            $("#ddlWCECN").empty();



            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWCECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlWCECN").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

                    });
                    $("#ddlWCECN").val(sessionStorage.WC);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDepECN(WC) {

            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDepartment",
                data: '{Department: "' + WC + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $.each(_data, function (_data, value) {
                        $("#ddlDepECN").append('<option value=' + value.DEPT_CODE + '>' + value.DEPT_ABB_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function fullImage(image) {
            $("#imgBig").attr("src", image);
            $("#modalPicture").modal();
        }
        function bindData() {

            $.ajax({
                type: "POST",
                url: "DataRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: true,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait ...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var table = $('#example').DataTable({
                        destroy: true,
                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'Sending Number Control',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        data: _data,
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
                                    var image;
                                    var user = row.IMAGE;
                                    if (user != null) {
                                        image = "../../content/FilePicture/" + user + "";
                                    }
                                    else {
                                        image = "../../content/FilePicture/no_image.png";
                                    }



                                    return "<a href='#' onclick = 'fullImage(" + '"' + image + '"' + ")' ><img  class='card-img-top border border-success' src='" + image + " ' alt='Card image cap'  width='100%' height='180' stlye='position:relative'></a>";
                                }
                            },

                            {
                                "data": function (row, type, val, meta) {
                                    var drawing;
                                    var user = row;
                                    if (user.DRAWING != null) {
                                        drawing = "../../content/FileDrawing/" + user.DRAWING + "";
                                    }
                                    else {
                                        drawing = null;
                                    }

                                    if (user.WC_CODE != sessionStorage.WC) {

                                        if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                                            drawing = "../../content/FileDrawing/" + user.DRAWING + "";
                                        }
                                        else {
                                            drawing = "Access denied";
                                        }

                                    }

                                    var str2 = "";
                                    str2 += "<h5><span style='font-weight:bold'> CODE : </span>&nbsp;" + row.JIG_CODE + "</br>";
                                    str2 += "<span style='font-weight:bold'> NAME : </span>&nbsp;" + row.JIG_NAME + "</br>";
                                    str2 += "<span style='font-weight:bold'> RANK : </span>&nbsp;" + row.JIGRANK + "</br>";
                                    str2 += "<span style='font-weight:bold'> REVISION : </span>&nbsp;" + row.REV + "</br>";
                                    str2 += "<span style='font-weight:bold'> DESIGNER : </span>&nbsp;" + row.DESIGNBY + "</br>";
                                    str2 += "<span style='font-weight:bold'> STATUS : </span>&nbsp;" + row.STATUS + "</br>";
                                    str2 += "<a href='#' onclick = 'downloadDrawing(" + '"' + drawing + '"' + ")' style='font-weight:bold'> Drawing : &nbsp;" + row.DRAWING + "</a><br/>";
                                    str2 += "<a href='#' onclick = 'downloadDesignSpecSheet(" + '"' + row.SPECSHEET_FILE + '"' + ")' style='font-weight:bold'> Design Spec Sheet : &nbsp;" + row.SPECSHEET_FILE + "</a><br/>";
                                    str2 += "<a href='#' onclick = 'downloadDesignReview(" + '"' + row.DESIGN_REVIEW + '"' + ")' style='font-weight:bold'> Design Review : &nbsp;" + row.DESIGN_REVIEW + "</a></br>";
                                    str2 += "<a href='#' onclick = 'downloadFileEstCost(" + '"' + row.CPQ + '"' + ")' style='font-weight:bold'> Estimate Cost : &nbsp;" + row.CPQ + "</a></br>";
                                    str2 += "<a href='#' onclick = 'downloadFileInspection(" + '"' + row.INS_FILE + '"' + ")' style='font-weight:bold'> Inspection : &nbsp;" + row.INS_FILE + "</a></br>";
                                    str2 += "<a href='#' onclick = 'downloadRequestSpecSheet(" + '"' + row.REQUEST_SPEC + '"' + ")' style='font-weight:bold'> Request Spec Sheet : &nbsp;" + row.REQUEST_SPEC + "</a></br>";
                                    str2 += "<a href='#' onclick = 'SeeMore(" + '"' + row.JIG_CODE + '"' + ")' style='font-weight:bold'> Read more... : &nbsp;" + "" + "</a>" + "</h5>";
                                   
                                    return str2 ;
                                }
                            }
                            ,
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    var status;

                                    if (row.STATUS == "Approved") {
                                        status = "Attach Complete";
                                    }
                                    else {
                                        status = "Wait Attach ";
                                    }
                                    var str = "";
                                    str += "</br><h5>" + "<span style='font-weight:bold'>MAKING BY : </span>&nbsp;" + row.WC_CODE + "(" + row.DEPT_ABB_NAME + ")</br>";
                                    str += "</br></br>" + "<span style='font-weight:bold'>PREPARE BY : </span>&nbsp;" + row.PREPAREBY +" " +row.DATEPREPARED + "</br>";
                                    str += "<span style='font-weight:bold'>J3 CHECK BY :  </span>&nbsp;" + row.CHECKBY + " " + row.DATECHECK  + "</br>";
                                    str += "<span style='font-weight:bold'>J4 CHECK BY :  </span>&nbsp;" + row.J4CHCEKBY + " " + row.DATE_J4CHECK + "</br>";
                                    str += "<span style='font-weight:bold'>MM CHECK BY :  </span>&nbsp;" + row.MTCHECKBY + " " + row.DATE_MTCHECK  + "</br>";
                                    str += "<span style='font-weight:bold'>SMGR CHECKE BY:  </span>&nbsp;" + row.JPCHECKBY + " " + row.DATE_JPCHECK  + "</br>";

                                    if (row.DATEAPPROVE == null) {
                                        row.DATEAPPROVE = "-";
                                    }
                                    str += "<span style='font-weight:bold'>MGR APPROVED BY :  </span>&nbsp;" + row.APPROVEBY + " " + row.DATEAPPROVE  + "</br>";
                                    // str += "</br>" + "<span style='font-weight:bold'>DRAWING STATUS :  </span>&nbsp;" + status + "</br>" + "</h5>";
                                    return str;
                                }
                            }

                        ]
                    });

                    $('#example thead tr:eq(0) th').each(function (i) {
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
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        $(document).ready(function () {
            bindData();
            //$(".imgLiquid").imgLiquid({ fill: true });
            //$('body').on('click', '#btnExport', function () {
            //    var result_json = JSON.stringify($("#jsGrid").jsGrid("option", "data")); 
            //    JSONToCSVConvertor(result_json, "Excel", true);

            //});
            $('body').on('click', '#btnSearch', function () {
                //  var _data = getDataRegisterJig();

                bindData();



            });

        });


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : สืบค้นข้อมูลการลงทะเบียน Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center;">
                    <br />
                    <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>

                </div>
            </div>

        </div>
    </div>
    <%--  <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <div class="form-horizontal ">
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                            <div class="col-sm-10">
                                <input id="txtJigName" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                            <div class="col-sm-10">

                                <input id="txtJigCode" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Revision :</label>
                            <div class="col-sm-10">
                                <input id="txtRevision" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Rank :</label>
                                <div class="col-sm-10">
                                    <input id="txtRank" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">แนบไฟล์ :</label>
                                <div class="col-sm-10">
                                    <input id="filePicture" type="file" class="form-control" accept=".jpg, .jpeg" />
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnUpPicture" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>--%>

    <div id="modalPicture" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body" style="text-align: center">

                    <img alt="" src="#" id="imgBig" width="850" />
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>




    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="form-control">
                    <option value="0">กรุณาเลือก</option>
                    <%--     <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>--%>
                    <option value="JIGRANK">Rank</option>
                    <option value="REV">Revision</option>
                    <%--   <option value="WC_CODE">Marking By (WC)</option>--%>
                </select>
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-default" type="button" id="btnSearch">
                            <i class="fa fa-search"></i>Click
                        </button>
                        <%--<button class="btn btn-success" type="button" id="btnExport">
                            <i class="fa fa-file"></i>&nbsp;&nbsp;Excel
                        </button>--%>
                    
                    </span>
                </div>
                <asp:LinkButton ID="btnExport" class="btn btn-success" OnClick="btnExport_Click" runat="server"> <i class="fa fa-file"></i>&nbsp;&nbsp;Excel</asp:LinkButton>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div style="color: #8b0707" id="countAttachPicture"></div>

    <table id="example" class="table table-striped table-bordered" style="font-size: 12px;">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th style="width: 25%">Images<i class="fa fa-sort"></i></th>
                <th style="width: 40%">Detail<i class="fa fa-sort"></i></th>
                <th>TimeLine<i class="fa fa-sort"></i></th>
            </tr>
            <tr id="tbl_header1">
                <th style="width: 3%">#</th>
                <th style="width: 7%">Images<i class="fa fa-sort"></i></th>
                <th>Detail<i class="fa fa-sort"></i></th>
                <th>TimeLine<i class="fa fa-sort"></i></th>
            </tr>
        </thead>
    </table>
    <div id="jsGrid"></div>




    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false">
        <HeaderStyle ForeColor="#ffffff" BackColor="#1e1e1e" />
        <Columns>
            <asp:BoundField DataField="MODEL" HeaderText="MODEL" />
            <asp:BoundField DataField="JIG_NAME" HeaderText="JIG_NAME" />

            <asp:BoundField DataField="JIG_CODE" HeaderText="JIG_CODE" />
            <asp:BoundField DataField="JIGRANK" HeaderText="JIGRANK" />
            <asp:BoundField DataField="WC_CODE" HeaderText="WC_CODE" />
            <asp:BoundField DataField="WC_ABB_NAME" HeaderText="WC_ABB_NAME" />
            <asp:BoundField DataField="DESIGNBY" HeaderText="DESIGN BY" />
            <asp:BoundField DataField="MODIFYBY" HeaderText="MODIFY BY" />
            <asp:BoundField DataField="REV" HeaderText="REV" />
            <asp:BoundField DataField="TYPE_REGISTER" HeaderText="TYPE REGISTER" />
            <asp:BoundField DataField="TIME3D" HeaderText="TIME3D" />
            <asp:BoundField DataField="TIME2D" HeaderText="TIME2D" />
            <asp:BoundField DataField="ECN_DESIGN_TIME" HeaderText="ECN DESIGN TIME" />
            <asp:BoundField DataField="COST_MAKING" HeaderText="EST. COST" />
            <asp:BoundField DataField="PREPAREBY" HeaderText="PREPARE BY" />
            <asp:BoundField DataField="DATEPREPARED" HeaderText="PREPARE DATE" />
            <asp:BoundField DataField="CHECKBY" HeaderText="CHECK BY" />
            <asp:BoundField DataField="DATECHECK" HeaderText="CHECK DATE" />
            <asp:BoundField DataField="APPROVEBY" HeaderText="APPROVE BY" />
            <asp:BoundField DataField="DATEAPPROVE" HeaderText="APPROVE DATE" />
            <asp:BoundField DataField="INS_FILE" HeaderText="INS FILE" />
            <asp:BoundField DataField="CPQ" HeaderText="EST COST FILE" />
            <asp:BoundField DataField="IMAGE" HeaderText="IMAGE" />
            <asp:BoundField DataField="DRAWING" HeaderText="DRAWING" />
            <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
            <asp:BoundField DataField="INVEN_GROUP_NAME" HeaderText="INVEN GROUP" />
            <asp:BoundField DataField="JIGTYPE" HeaderText="JIGTYPE" />
        </Columns>
    </asp:GridView>




    <div id="modalRes" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog " style="width: 70%; height: 95%; overflow-y: auto">
            <div class="modal-content">
                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold">
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">

                        <div class="well form-horizontal " id="detail_jig">
                            <fieldset>
                                <!-- Form Name -->
                                <legend>More Information!!!!</legend>


                                <div class="row">
                                    <div class="col-md-6">
                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">Model</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                                    <input type="text" id="ddlModel" class="form-control" readonly />

                                                    <%--<select id="ddlModel" class="form-control btn btn-default" style="width: 100%">
                                         </select>--%>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">Jig Code</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtJigCode" type="text" class="form-control" placeholder="กรอก JigCode" readonly />
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">Jig Name</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtJigName" type="text" class="form-control" placeholder="กรอก JigName" readonly />
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">Revision</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                                    <input id="txtRev" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="XXX" maxlength="3" readonly />

                                                </div>
                                            </div>
                                        </div>


                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">Designer</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                                    <select id="ddlDesigner" class="form-control" disabled>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">Rank</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <select id="ddlRank" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option>A</option>
                                                        <option>B1</option>
                                                        <option>B2</option>
                                                        <option>C</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Register By</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-home"></i></span>
                                                    <select name="state" class="form-control selectpicker" id="ddlWC" disabled="disabled">
                                                    </select>
                                                    <select name="state" class="form-control selectpicker" id="ddlDep" disabled="disabled">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label class="col-md-12">Type Of Jig</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                                    <select id="ddlJigType" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="INS_JIG">INS_JIG</option>
                                                        <option value="CAMERA">CAMERA</option>
                                                        <option value="FA_MACHINE">FA_MACHINE</option>
                                                        <option value="INS_JIG">INS_JIG</option>
                                                        <option value="LINE_JIG">LINE_JIG</option>
                                                        <option value="MOLD_JIG">MOLD_JIG</option>
                                                        <option value="PCB_JIG">PCB_JIG</option>
                                                        <option value="PWB_JIG">PWB_JIG</option>
                                                        <option value="AGV">AGV</option>
                                                        <option value="SECOND_PROCESS">SECOND_PROCESS</option>
                                                        <option value="HEAD_INSPECTION">HEAD_INSPECTION</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">Jig Combo M, E </label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                                                    <select id="ddlMain" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="M">M</option>
                                                        <option value="E">E</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">Type of Product</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <select id="ddlTypeOfProduct" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="New_Model">New_Model</option>
                                                        <option value="Minor_Change">Minor_Change</option>
                                                        <option value="Current_Model">Current_Model</option>
                                                    </select>


                                                </div>
                                            </div>
                                        </div>


                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12 control-label">Phase Request</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <select id="ddlPhaseRequest" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option>Try0</option>
                                                        <option>MT1</option>
                                                        <option>MT2</option>
                                                        <option>MP</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Reason of Request</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <textarea id="txtReason" class="form-control"></textarea>

                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label class="col-md-12"></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <button type="button" id="btnApproveNewDesign" class="btn btn-primary"><i class="fa fa-check-circle"></i>Approve</button>
                                                <button type="button" id="btnReturnNewDesign" class="btn btn-default"><i class="fa fa-backward"></i>Return</button>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="col-md-12">Type Attach</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <select id="ddlTypeOfAttach" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="1">Drawing By CHT</option>
                                                        <option value="2">Drawing By Oversea</option>
                                                        <option value="3">Drawing By Supplier</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label id="lbDesignTime" class="col-md-12"></label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon">Designer</span>
                                                    <input id="txtDesignTime" type="number" class="form-control" style="width: 100%" readonly />
                                                    <span class="input-group-addon" type="number">J3</span>
                                                    <input id="txtJ3" class="form-control" style="width: 100%" readonly />
                                                    <span class="input-group-addon">J4</span>
                                                    <input id="txtJ4" class="form-control" style="width: 100%" readonly />
                                                    <span class="input-group-addon">M1</span>
                                                    <input id="txtM1" class="form-control" style="width: 100%" readonly/>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">EST.Cost Marking(KB)</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 100%" readonly />

                                                </div>
                                            </div>
                                        </div>
                                       
                                    </div>

                                </div>



                            </fieldset>
                        </div>


                    </div>
                    <div class="modal-footer">
                    </div>
                </div>
            </div>

        </div>
    </div>

    <div id="modalResECN" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog" style="width: 70%; height: 95%; overflow-y: auto">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">

                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="well form-horizontal " style="display: none" id="detail_jig_ECN">
                            <fieldset>

                                <!-- Form Name -->
                                <legend>More Information !!!!</legend>

                                <div class="row">

                                    <div class="col-md-6">
                                        <!-- Text input-->
                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">MODEL</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                                    <input type="text" id="ddlModelECN" class="form-control" style="width: 100%" />




                                                </div>
                                            </div>
                                        </div>
                                        <!-- Text input-->
                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">JIG CODE</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>

                                                    <input id="txtJigCodeECN" placeholder="E31 PANEL PCB ASSY JIG" class="form-control" type="text" readonly="readonly">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">JIG NAME</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input id="txtJigNameECN" name="first_name" placeholder="QM4-5163-A01" class="form-control has-error" type="text">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->
                                        <div class="form-group">
                                            <label class="col-md-12">RANK</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                                    <input id="txtRankECN" placeholder="" class="form-control" type="text">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">REVISION</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <input id="txtRevECN" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Text input-->

                                        <div class="form-group">
                                            <label class="col-md-12">DESIGNER</label>
                                            <div class="col-md-8 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                                    <select name="state" class="form-control selectpicker" id="ddlDesignerECN">
                                                    </select>

                                                </div>
                                            </div>
                                        </div>


                                        <!-- Text input-->
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Register By</label>
                                            <div class="col-md-4 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-home"></i></span>
                                                    <select name="state" class="form-control selectpicker" id="ddlWCECN" disabled="disabled">
                                                    </select>
                                                    <select name="state" class="form-control selectpicker" id="ddlDepECN" disabled="disabled">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group">
                                            <label class="col-md-12">ECN CATEGORY</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                                    <select name="state" class="form-control selectpicker" id="ddlECNCatgory">
                                                        <option value="0">---Please select---</option>
                                                        <option value="PDE_DESIGN_MISS">PDE_DESIGN_MISS</option>
                                                        <option value="MP_DRAWING_ECN">MP_DRAWING_ECN</option>
                                                        <option value="USER_REQUEST">USER_REQUEST</option>
                                                    </select>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12">DESIGN TIME</label>
                                            <div class="col-md-12 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <input id="txtEcnDesignTime" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" onkeyup="SetDelayECN(event);">
                                                    <span class="input-group-addon"><i>3D</i></span>
                                                    <input id="txt3DECN" class="form-control" style="width: 100%" readonly />
                                                    <span class="input-group-addon"><i>2D</i></span>
                                                    <input id="txt2DECN" class="form-control" style="width: 100%" readonly />

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label class="col-md-12">ESTIMATE COST MARKING(KB)</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                                    <input id="txtEcnDesignCost" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12">File EST.Cost</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <input type="hidden" id="FileEstCodt" />
                                                    <a href="#" onclick="downloadFileEstCost();" class="btn btn-default btn-sm">Download Click </a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group" style="display: none">
                                            <label class="col-md-4 control-label">Reason of ECN</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <textarea id="txtReasonECN" class="form-control"></textarea>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="form-group" style="display: none">
                                            <label class="col-md-12">SEND TO CHECK</label>
                                            <div class="col-md-8 selectContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                                                    <select name="state" id="ddlSendingCheckECN" class="form-control selectpicker">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>


                                        <div class="form-group">
                                            <label class="col-md-12">..</label>
                                           <%-- <div class="col-md-6 inputGroupContainer">
                                                <button id="btnApproveECN" class="btn btn-primary btn-lg"><i class="fa fa-check-circle"></i>Approve</button>
                                                <button id="btnReturnECN" class="btn btn-default btn-lg"><i class="fa fa-backward"></i>Return</button>
                                            </div>--%>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="col-md-12">Type Attach</label>
                                            <div class="col-md-6 inputGroupContainer">
                                                <div class="input-group">
                                                    <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                                    <select id="ddlTypeOfAttachECN" class="form-control" disabled>
                                                        <option value="0">กรุณาเลือก</option>
                                                        <option value="1">Drawing By CHT</option>
                                                        <option value="2">Drawing By Oversea</option>
                                                        <option value="3">Drawing By Supplier</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                       
                                    </div>
                                </div>



                            </fieldset>
                        </div>



                    </div>
                    <div class="modal-footer">
                    </div>
                </div>
            </div>

        </div>
    </div>

</asp:Content>
