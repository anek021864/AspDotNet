<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="QueuePrintBarcode.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.QueuePrintBarcode" %>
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
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">
        function binData() {
            var result;

            $.ajax({
                type: "POST",
                url: "ApproveRegister.aspx/AjaxGetDatWaitApproveRegister",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    for (var i = 0; i < _data.length; i++) {
                        _data[i].index = i + 1;
                    }
                    if (sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin") {


                        var table = $('#example').DataTable({

                            searching: true,
                            data: _data,
                            deferRender: true,
                            destroy: true,
                            columns: [
                                { "data": "index" },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                { "data": "REV" },
                                { "data": "JIGRANK" },
                                { "data": "TYPE_REGISTER" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        var result;

                                        result = "<span>" + row.PREPARED + "(" + row.DATEPREPARED + ")" + "</span>";

                                        // 'sort', 'type' and undefined all just use the integer
                                        return result;
                                    }
                                },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        var result;

                                        result = "<span>" + row.CHECKED + "(" + row.DATECHECK + ")" + "</span>";

                                        // 'sort', 'type' and undefined all just use the integer
                                        return result;
                                    }
                                },
                                {

                                    "data": function (row, type, val, meta) { // can be null or undefined
                                        return "<button type='button' onclick = ' SeeMore(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-primary btn-xs'><i class='fa fa-angle-double-right'></i> SeeMore</button>"
                                    }
                                }
                                //,
                                //{

                                //    "data": function (row, type, val, meta) { // can be null or undefined
                                //        return "<button type='button' onclick = 'ApproveRegister(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-success btn-xs'><i class='fa fa-check-square'></i> Approve</button>"
                                //    }
                                //}
                                //,

                                //{

                                //    "data": function (row, type, val, meta) {

                                //        return "<button type='button'  onclick = 'RejectRegister(" + '"' + row.JIG_CODE + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-eject'></i> Reject</button>"
                                //    }
                                //}
                            ]
                        });



                    }
                    else {


                        var table = $('#example').DataTable({

                            searching: true,
                            data: _data,
                            deferRender: true,
                            destroy: true,
                            columns: [
                                { "data": "index" },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                { "data": "REV" },
                                { "data": "JIGRANK" },
                                { "data": "TYPE_REGISTER" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        var result;

                                        result = "<span>" + row.PREPARED + "(" + row.DATEPREPARED + ")" + "</span>";

                                        // 'sort', 'type' and undefined all just use the integer
                                        return result;
                                    }
                                },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        var result;

                                        result = "<span>" + row.CHECKED + "(" + row.DATECHECK + ")" + "</span>";

                                        // 'sort', 'type' and undefined all just use the integer
                                        return result;
                                    }
                                },
                                {

                                    "data": function (row, type, val, meta) { // can be null or undefined
                                        return "<i class='fa fa-user'>Wait->Manager</i>";
                                    }
                                }
                                //,
                                //{

                                //    "data": function (row, type, val, meta) { // can be null or undefined
                                //        return "<button type='button' onclick = 'ApproveRegister(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-success btn-xs'><i class='fa fa-check-square'></i> Approve</button>"
                                //    }
                                //}
                                //,

                                //{

                                //    "data": function (row, type, val, meta) {

                                //        return "<button type='button'  onclick = 'RejectRegister(" + '"' + row.JIG_CODE + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-eject'></i> Reject</button>"
                                //    }
                                //}
                            ]
                        });
                    }


                    $("#tbbeforeRegister").append(result);
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }


        $(document).ready(function () {
            binData();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>
