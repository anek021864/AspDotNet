

var CountNo = 0;
function binData() {
    var result;

    $.ajax({
        type: "POST",
        url: "ApproveRegister.aspx/AjaxGetDatWaitApproveRegister",
        data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '"}',
        contentType: "application/json; charset=utf-8",
        async: false,
        dataType: "json",
        beforeSend: function () {
            $("#modalMsgLoading").modal({
                backdrop: 'static',
                keyboard: false
            });
            //  obj.innerHTML = " <div style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif' /><br>Loading</div> ";
        },
        success: function (response) {
            _data = response.d;
            _data = $.parseJSON(_data);
            //for (var i = 0; i < _data.length; {
            //    _data[i].index = i + 1;
            //}
            if (sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin") {
                var table = $('#example').DataTable({

                    searching: true,
                    data: _data,
                    deferRender: true,
                    destroy: true,
                    columns: [
                      {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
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
                                return "<button type='button' onclick=' SeeMore(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-primary btn-xs'><i class='fa fa-angle-double-right'></i> SeeMore</button>"
                            }
                        }
                        //,
                        //{

                        //    "data": function (row, type, val, meta) { // can be null or undefined
                        //        return "<button type='button' onclick='ApproveRegister(" + '"' + row.JIG_CODE + '"' + ")'  class='btn btn-success btn-xs'><i class='fa fa-check-square'></i> Approve</button>"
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
function ModalComment(JigCode) {
    $("#txtJigcode").empty();
    $("#txtJigcode").append(JigCode);
    $("#modalReject").modal();


}
function ApproveRegister(JigCode) {

    if (confirm("Please Check Drawing Paper and Data in System befor Approve \r\n Are you sure?") == false) {
        return false;
    }
    $.ajax({
        type: "POST",
        url: "ApproveRegister.aspx/AjaxApproveRegister",
        data: '{JigCode: "' + JigCode + '",Status: "' + "WaitAttach" + '",ApproveBy: "' + sessionStorage.Empno + '"}',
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
            // _data = $.parseJSON(_data);

            if (_data == "true") {
                $("#modalOrder").modal("toggle");

                swal.fire({
                    title: "System notification message",
                    text: "Order approved successfully",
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
                        window.location = "../../View/Design/ApproveRegister.aspx";
                    }
                });

            }
            else {
                toastr.error(_data + " or contact Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
    });
}
function RejectRegister(JigCode) {
    $("#txtJigcode").val(JigCode);
    $("#modalReject").modal();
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
                $("#jsGrid").css("display", "none");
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


                $("#detail_jig").css("display", "block");
                $("#jsGrid").css("display", "none");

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

                $("#ddlModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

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

                $("#ddlModelECN").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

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
$(document).ready(function () {
    binData(); 
    $('body').on('click', '#btnApproveNewDesign', function () {

        if (confirm("Are you sure?") == false) {
            return false;
        }
        ApproveRegister($("#txtJigCode").val());
        return false;
    });
    $('body').on('click', '#btnReturnNewDesign', function () {

        if (confirm("Are you sure?") == false) {
            return false;
        }

        $("#modalRes").modal('toggle');
        RejectRegister($("#txtJigCode").val());
        return false;
    });

    $('body').on('click', '#btnApproveECN', function () {

        if (confirm("Are you sure?") == false) {
            return false;
        }
        ApproveRegister($("#txtJigCodeECN").val());
        return false;
    });
    $('body').on('click', '#btnReturnECN', function () {

        if (confirm("Are you sure?") == false) {
            return false;
        }

        $("#modalResECN").modal('toggle');
        RejectRegister($("#txtJigCodeECN").val());

        return false;
    });




    $('body').on('click', '#btnComment', function () {

        if (confirm("Are you sure?") == false) {
            return false;
        }
        $.ajax({
            type: "POST",
            url: "ApproveRegister.aspx/AjaxRejectRegister",
            data: '{JigCode: "' + $("#txtJigcode").val() + '",Status: "' + "Rejected" + '",Remark: "' + $("#txtComment").val() + '"}',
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
                //_data = $.parseJSON(_data);

                if (_data == "true") {
                    $("#modalReject").modal("toggle");
                    swal.fire({
                        title: "System notification message",
                        text: "Order returned successfully",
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
                            binData();
                        }
                    });
                }
                else {
                    toastr.error(_data + "     ไม่สามารถ reject กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        });
    });
    $("#jsGrid").jsGrid({


        //....................... Load Data ........................................
        onDataLoading: function (args)// before controller.loadData
        {

            LoadingAnimationStart(LoadingAnimationAfterStartTime, "Data Loading  ....");

        },
        onDataLoaded: function (args) // on done of controller.loadData
        {
            $("#lblUpdateDataOn").show();
            $("#lblUpdateDataOn").text('Load data on :' + moment().format("DD-MM-YYYY HH:mm:ss"));
            LoadingAnimationStop();

        },
        //.........................................................................


        //..................... On Chang Page ......................................
        onRefreshing: function (args) {

            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
        },
        //...........................................................................
    });




});
