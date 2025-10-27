<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MoveLocation.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Location.MoveLocation" %>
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
    <script type="text/javascript" charset="utf-8">
        function CheckInput() {

            
            

            //if ($("#ddlWC").val() == "0") {
            //    $("#ddlWC").focus();
            //    toastr.error("กรุณาป้อน Work Center!!!", "ข้อความแจ้งเตือนจากระบบ", {
            //        "closeButton": false,
            //        "debug": false,
            //        "newestOnTop": false,
            //        "progressBar": true,
            //        "positionClass": "toast-top-left",
            //        "preventDuplicates": false,
            //        "onclick": null,
            //        "showDuration": "300",
            //        "hideDuration": "1000",
            //        "timeOut": "3000",
            //        "extendedTimeOut": "1000",
            //        "showEasing": "swing",
            //        "hideEasing": "linear",
            //        "showMethod": "fadeIn",
            //        "hideMethod": "fadeOut"

            //    });
            //    return false;
            //}
            //if ($("#ddlDep").val() == "0") {
            //    $("#ddlDep").focus();
            //    toastr.error("กรุณาป้อน Depratment!!!", "ข้อความแจ้งเตือนจากระบบ", {
            //        "closeButton": false,
            //        "debug": false,
            //        "newestOnTop": false,
            //        "progressBar": true,
            //        "positionClass": "toast-top-left",
            //        "preventDuplicates": false,
            //        "onclick": null,
            //        "showDuration": "300",
            //        "hideDuration": "1000",
            //        "timeOut": "3000",
            //        "extendedTimeOut": "1000",
            //        "showEasing": "swing",
            //        "hideEasing": "linear",
            //        "showMethod": "fadeIn",
            //        "hideMethod": "fadeOut"

            //    });
            //    return false;
            //}
            if ($("#ddlModel").val() == "0") {
                $("#ddlModel").focus();
                toastr.error("กรุณาเลือก Model!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                return false;
            }
            if ($("#ddlCell").val() == "0") {
                $("#ddlCell").focus();
                toastr.error("กรุณาเลือก Cell !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                return false;
            } 
           
            return true;

        }
        function setModel() {
            var _data;
            $("#ddlModel").empty();
            $.ajax({
                type: "POST",
                url: "MoveLocation.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlModel").append("<option value=" + '"' + value.MODEL + '"' + ">" + value.MODEL + "</option>");
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function setCell(Model) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlCell").empty();
            $.ajax({
                type: "POST",
                url: "MoveLocation.aspx/AjaxGetCell",
                data: '{Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlCell").append("<option value=" + "0" + ">" + "กรุณาเลือก" + "</option>");
                    $.each(_data, function (_data, value) {
                        $("#ddlCell").append("<option value=" + '"' + value.CELL + '"' + ">" + value.CELL + "</option>"); 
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
                url: "MoveLocation.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlDep").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlWC").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDep(WC) {

            $.ajax({
                type: "POST",
                url: "MoveLocation.aspx/AjaxGetDepartment",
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
        $(document).ready(function () {
            $('#txtFixAsset').focus();
            setWC();
            setModel();
            setCell(); 
            setDep($("#ddlWC").val());

            $('body').on('click', '#btnUpdateLocation', function () {

                if (CheckInput()) {

                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                USERINLINE: (sessionStorage.Empno),
                                WC_INSTOCK: $("#ddlWC").val(),
                                DEP_INSTOCK: $("#ddlDep").val(),
                                MODEL_INSTOCK: $("#ddlModel").val(),
                                CELL_INSTOCK: $("#ddlCell").val(),
                                FIXASSET_OFFICIAL: table.rows[r].cells[2].innerHTML
                            });
                            listData.push(tempData)
                        }

                        $.ajax({
                            type: "POST",
                            url: "MoveLocation.aspx/setUpdateLocation",
                            data: "{Location: " + JSON.stringify(listData) + "}",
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
                                _data = $.parseJSON(_data);

                                if (_data == true) {
                                    //toastr.success("Receive Jig/Tool เรียบร้อยแล้วครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                                    //    "closeButton": false,
                                    //    "debug": false,
                                    //    "newestOnTop": false,
                                    //    "progressBar": true,
                                    //    "positionClass": "toast-bottom-left",
                                    //    "preventDuplicates": false,
                                    //    "onclick": null,
                                    //    "showDuration": "300",
                                    //    "hideDuration": "1000",
                                    //    "timeOut": "5000",
                                    //    "extendedTimeOut": "1000",
                                    //    "showEasing": "swing",
                                    //    "hideEasing": "linear",
                                    //    "showMethod": "fadeIn",
                                    //    "hideMethod": "fadeOut"

                                    //});
                                    //$("#tbbeforeRegister").empty();
                                    swal.fire({
                                        title: "System notification message",
                                        text: "Update Location Jig/Tool เรียบร้อยแล้วครับ",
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
                                            window.location = "../../View/Location/MoveLocation.aspx";
                                        }
                                    });
                                     
                                }
                                else {
                                    toastr.error("ไม่สามารถลงทะเบียนได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                                if (XMLHttpRequest.responseJSON == undefined) {
                                    if (XMLHttpRequest.statusText == 'timeout') {
                                        result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                                    } else if (XMLHttpRequest.statusText == 'NetworkError') {
                                        result = [false, 'NetworkError'];
                                    } else {
                                        result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                                    }
                                } else if (XMLHttpRequest.responseJSON.Message != undefined)
                                    result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                            }

                        });
                    }
                    else {
                        toastr.error("ไม่มีข้อมูล!!!", "ข้อความแจ้งเตือนจากระบบ", {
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



            $("#txtFixAsset").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {


                    var str1 = $("#txtFixAsset").val();
                    var str2 = "AGY";
                    if (str1.indexOf(str2) != -1) {

                    }
                    else {
                        $("#txtFixAsset").val("");
                    }

                    $("#txtSearch").prop("readOnly", false);
                    $('#txtSearch').focus();
                }
            });


            $("#txtSearch").on('keydown', function postinput() {
              
                var key = event.keyCode;
                if (key == 13) {
                     
                  

                    var table = document.getElementById('tbbeforeRegister');
                    var CheckReplete = false;
                    for (var r = 0, n = table.rows.length; r < n; r++) {

                        if (table.rows[r].cells[1].innerHTML == $('#txtSearch').val()) {
                            CheckReplete = true;
                        }

                    }

                    if (!CheckReplete) {
                        var result = "";
                        $.ajax({
                            type: "POST",
                            url: "MoveLocation.aspx/AjaxGetDataStock",
                            data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + $("#txtSearch").val() + '"}',
                            contentType: "application/json; charset=utf-8",
                            sync: false,
                            dataType: "json",
                            pageSize: 10,
                            beforeSend: function () {
                                $("#modalMsgLoading").modal({
                                    backdrop: 'static',
                                    keyboard: false
                                });
                                //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                            },
                            success: function (response) {
                                var CountNo = 1;
                                _data = response.d;
                                _data = $.parseJSON(_data);


                                if (_data.length > 0) {

                            
                                        result += "<tr >";
                                        result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                        result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                                        result += "<td>" + $("#txtFixAsset").val() + "</td>";
                                        result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                                        result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                                        result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["WC_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["DEPT_ABB_NAME"] + "</td>";
                                        result += "<td>" + _data[0]["MODEL_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["CELL_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["N_UPDATE_LOCAT"] + "</td>";
                                        result += "<td>" + _data[0]["DATE_USERINLINE"] + "</td>";
                                     

                                        result += "</tr>";
                                        $("#tbbeforeRegister").append(result);
                                        $("#modalRes").modal('toggle');
                                        $("#countScan").empty();
                                        $("#countScan").append(table.rows.length);


                                        $("#txtFixAsset").val("");
                                        $("#txtSearch").val("");
                                        $("#txtSearch").prop("readOnly", true);
                                        $('#txtFixAsset').focus();
                                    
                                }
                                else {
                                    toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                                $("#modalMsgLoading").modal('toggle');
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });

                    }
                    else {
                        toastr.error("ข้อมูลซ้ำ มีในรายการแล้ว!!!", "ข้อความแจ้งเตือนจากระบบ", {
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


                        $("#txtFixAsset").val("");
                        $("#txtSearch").val("");
                        $("#txtSearch").prop("readOnly", true);
                        $('#txtFixAsset').focus();
                    }
                   
                    return false;
                }

              
            });

            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                setDep($("#ddlWC").val());
            });

            $('body').on('change', '#ddlModel', function () {
                $("#ddlCell").empty();
                setCell($("#ddlModel").val());
            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false">
        <HeaderStyle ForeColor="#ffffff" BackColor="#1e1e1e" />
        <Columns>
            <asp:TemplateField>
                <ItemTemplate>
                    <%# Container.DataItemIndex+1 %>
                </ItemTemplate>
                <ItemStyle Width="30px" HorizontalAlign="Center" />
            </asp:TemplateField>
            <asp:BoundField DataField="STOCK_ID" HeaderText="ID" />
            <asp:BoundField DataField="MODEL" HeaderText="Model Order" />
            <asp:BoundField DataField="JIG_NAME" HeaderText="Jig Name" />
            <asp:BoundField DataField="JIG_CODE" HeaderText="Jig Code" />
            <asp:BoundField DataField="USE" HeaderText="USE WC" />
            <asp:BoundField DataField="JIGRANK" HeaderText="Rank" />
            <asp:BoundField DataField="REV" HeaderText="Rev.Register" />
            <asp:BoundField DataField="REV_INSTOCK" HeaderText="Rev.Stock" />
            <asp:BoundField DataField="STATUS" HeaderText="Status Order" />
             <asp:BoundField DataField="USERORDER" HeaderText="Order By" />
            <asp:BoundField DataField="ACTUC_PRICE" HeaderText="Actual Price" />
            <asp:BoundField DataField="FIXASSET_OFFICIAL" HeaderText="F/A Official" />
            <asp:BoundField DataField="FIXASSET_TEMP" HeaderText="F/A Temp" />
            <asp:BoundField DataField="MODEL_INSTOCK" HeaderText="Model" />
            <asp:BoundField DataField="DEPT_ABB_NAME" HeaderText="DeptName" />
            <asp:BoundField DataField="WC_INSTOCK" HeaderText="WCCode" />
            <asp:BoundField DataField="CELL_INSTOCK" HeaderText="Cell" ReadOnly="true" />
            <asp:BoundField DataField="N_UPDATE_LOCAT" HeaderText="User Update Location By" />
            <asp:BoundField DataField="DATE_USERINLINE" HeaderText="User Update Location Date" />  
            <asp:BoundField DataField="STATUS_STOCK" HeaderText="Status Stock" /> 
             <asp:BoundField DataField="INVEN_GROUP_NAME" HeaderText="Inven Group" /> 
                  <asp:BoundField DataField="PRNUMBER" HeaderText="PR number" />
                
                
        </Columns>
    </asp:GridView>
    <h2><b class="fa fa-qrcode"></b><b> ระบบ Update Location Jig/Tool (Production Engineering Jig) </b></h2>
    <asp:LinkButton ID="LinkButton1"  class="btn btn-success" OnClick="LinkButton1_Click" runat="server"><i class="fa fa-file"></i>&nbsp;<b>Export Data Inventory</b> </asp:LinkButton>

 
    
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <table class="table-condensed">
                <tr>
                    <td>Fix Asset</td>
                    <td>    <input type="text" class="form-control" id="txtFixAsset" placeholder="Scan Fix Asset......" style="width: 600px;"></td>
                </tr>
                 <tr>
                    <td>Barcode</td>
                    <td> <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px; " readonly></td>
                </tr>
            </table>

              <div class="form-group">
            
            </div>
                 <div class="form-group">
               
            </div>
         <%--   <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
            </div>
            --%>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div class="row">
        <div style="border-width: 1px; border-style: dotted; padding-left: 15px">
            <h2><b>จำนวน  : <span class="badge" style="background-color: #ae1414; color: #ffffff" id="countScan">0</span>  รายการ </b></h2>

            <table class="table-condensed">
                <tr style="display:none">
                    <td>  WC:  </td>
                    <td>  <select id="ddlWC" class="btn btn-default" style="width: 200px">
                            </select></td>
                    <td>Dep: </td>
                    <td> <select id="ddlDep" class="btn btn-default" style="width: 200px">
                            </select></td>
                    <td></td>
                </tr>
                  <tr>
                    <td>Model:</td>
                    <td> <select id="ddlModel" class="form-control" style="width: 200px">
                            </select></td>
                    <td>Cell:</td>
                    <td> <select id="ddlCell" class="form-control" style="width: 200px">
                            </select></td>
                      <td>    <button type="button" id="btnUpdateLocation" class="btn btn-primary" data-toggle="modal"><i class="fa fa-map-marker"></i>&nbsp;Update Location</button></td>

                </tr>
            </table>

            

        </div>
    </div>
    <br />
    <table class="table table-bordered table-hover" style="font-size: 12px;color:black">
        <thead  >
            <tr>
                <th style="width: 3%"></th>
                <th>ID</th>
                 <th>F/A No.</th>
                <th>JigName</th>
                <th>JigCode</th>
                <th>Rev</th>
                <th>WC</th>
                <th>Dep</th>
                <th>Model</th>
                <th>Cell</th>
                <th>Update By</th>
                <th>Date</th>
                


            </tr>
        </thead>
        <tbody id="tbbeforeRegister">
        </tbody>
    </table>
</asp:Content>
