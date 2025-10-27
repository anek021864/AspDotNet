<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="PlaningBudget.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.ControlBudget.PlaningBudget" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.2.1.min.js"></script>
    <script src="../../dist/dropzone/dropzone.js"></script>
    <link href="../../dist/dropzone/dropzone.css" rel="stylesheet" />
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>

    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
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

        function validationExpend()
        {
            if (document.getElementById("txtSubledger").value == "") {
                document.getElementById("txtSubledger").focus();
                toastr.error("Input Subledger ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("ddlYearEP").value == "0") {
                document.getElementById("ddlYearEP").focus();
                toastr.error("เลือกปีงบประมาน ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
              && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setYear() {
          
            $("#ddlYear").empty();
            $("#ddlYear").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlYear").append('<option value=' + "2018" + '>' + "2018" + '</option>');
            $("#ddlYear").append('<option value=' + "2019" + '>' + "2019" + '</option>');
            $("#ddlYear").append('<option value=' + "2020" + '>' + "2020" + '</option>');
            $("#ddlYear").append('<option value=' + "2021" + '>' + "2021" + '</option>');
            $("#ddlYear").append('<option value=' + "2022" + '>' + "2022" + '</option>');
            $("#ddlYear").append('<option value=' + "2023" + '>' + "2023" + '</option>');
            $("#ddlYear").append('<option value=' + "2024" + '>' + "2024" + '</option>');
            $("#ddlYear").append('<option value=' + "2025" + '>' + "2025" + '</option>');
            $("#ddlYear").append('<option value=' + "2026" + '>' + "2026" + '</option>');
            
        }
        function setYearEP() {

            $("#ddlModelEP").empty();
            $.ajax({
                type: "POST",
                url: "PlaningBudget.aspx/AjaxGetPay",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModelEP").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlModelEP").append('<option value=' + value.PAY_ID + '>' + value.PAY_ID + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


            //$("#ddlModelEP").empty();
            //$("#ddlModelEP").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlModelEP").append('<option value=' + "N560" + '>' + "N560" + '</option>');

            $("#ddlYearEP").empty();
            $("#ddlYearEP").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2018" + '>' + "2018" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2019" + '>' + "2019" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2020" + '>' + "2020" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2021" + '>' + "2021" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2022" + '>' + "2022" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2023" + '>' + "2023" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2024" + '>' + "2024" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2025" + '>' + "2025" + '</option>');
            $("#ddlYearEP").append('<option value=' + "2026" + '>' + "2026" + '</option>');

        }
        function setModel() {
            $("#ddlModel").empty();
            $("#ddlBG").empty();
            $("#ddlBG").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "PlaningBudget.aspx/AjaxGetModel",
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
        function setBG(Model) {

            $("#ddlBudget").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "PlaningBudget.aspx/AjaxGetBudget",
                data: '{_Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlBG").empty();
                    $("#ddlBG").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlBG").append('<option value=' + value.BG + '>' + value.BG + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function Planing(BGCode, Model) {

            $.ajax({
                type: "POST",
                url: "ViewBudget.aspx/AjaxGetDataPlaningBudgetControl",
                data: '{Model: "' + Model + '",BG: "' + BGCode + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {

                },

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                   // setDrop();
                    $("#txtBUDGET_CODE").val(_data[0]["BUDGET_CODE"]);
                    $("#txtModel").val(_data[0]["MODEL"]);

                    $("#txtJan").val(_data[0]["M01P"]);
                    $("#txtFeb").val(_data[0]["M02P"]);
                    $("#txtMar").val(_data[0]["M03P"]);
                    $("#txtApr").val(_data[0]["M04P"]);
                    $("#txtMay").val(_data[0]["M05P"]);
                    $("#txtJun").val(_data[0]["M06P"]);
                    $("#txtJul").val(_data[0]["M07P"]);
                    $("#txtAug").val(_data[0]["M08P"]);
                    $("#txtSep").val(_data[0]["M09P"]);
                    $("#txtOct").val(_data[0]["M10P"]);
                    $("#txtNov").val(_data[0]["M11P"]);
                    $("#txtDec").val(_data[0]["M12P"]);



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $('#modalRepair').modal();

        } 
        function PlaningEP(BGCode, Year,Model) {

            $.ajax({
                type: "POST",
                url: "ViewBudget.aspx/AjaxGetDataPlaningBudgetEPControl",
                data: '{Year: "' + Year + '",BG: "' + BGCode + '",Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {

                },

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#txtBUDGET_CODE_EP").val(_data[0]["BUDGET_CODE"]);
                    $("#txtYEAR_BUDGET_EP").val(_data[0]["YEAR_BUDGET"]);
                    $("#txt_MODEL").val(_data[0]["MODEL"]);
                    $("#txtJanEP").val(_data[0]["M01P"]);
                    $("#txtFebEP").val(_data[0]["M02P"]);
                    $("#txtMarEP").val(_data[0]["M03P"]);
                    $("#txtAprEP").val(_data[0]["M04P"]);
                    $("#txtMayEP").val(_data[0]["M05P"]);
                    $("#txtJunEP").val(_data[0]["M06P"]);
                    $("#txtJulEP").val(_data[0]["M07P"]);
                    $("#txtAugEP").val(_data[0]["M08P"]);
                    $("#txtSepEP").val(_data[0]["M09P"]);
                    $("#txtOctEP").val(_data[0]["M10P"]);
                    $("#txtNovEP").val(_data[0]["M11P"]);
                    $("#txtDecEP").val(_data[0]["M12P"]);



                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $('#modalmenuExpend').modal();

        }

        function DeleteEqiptment(BGCode, Model) {

            if (confirm("Are you sure")) {
                $.ajax({
                    type: "POST",
                    url: "PlaningBudget.aspx/AjaxDeleteBudgetEqiptment",
                    data: '{Model: "' + Model + '",BG: "' + BGCode + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {

                    },
                    success: function (response) {
                        _data = response.d;
                        // _data = $.parseJSON(_data);
                        if (_data == "true") {
                            alert("Delete Success");
                            bindData();
                        }
                        else {

                        }

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(errorThrown);
                    }
                });

            }

            

        } 
        function DeleteExpend(BGCode, Model, Year) {
            if (confirm("Are you sure")) {
                $.ajax({
                    type: "POST",
                    url: "PlaningBudget.aspx/AjaxDeleteBudgetExpend",
                    data: '{Model: "' + Model + '",BG: "' + BGCode + '",Year: "' + Year + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {

                    },

                    success: function (response) {
                        _data = response.d;
                        if (_data == "true") {
                            alert("Delete Success");
                            bindDataEP();
                        }
                        else {

                        }


                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            }
          

        } 
        function bindData() {
            $.ajax({
                type: "POST",
                url: "ViewBudget.aspx/AjaxGetDataBudgetControl",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {

                },

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#example').DataTable({
                        destroy: true, 
                        responsive: true,
                        "orderable": false,
                        scrollX: true,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +

"<'row'<'col-sm-12'tr>>" +

"<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'Budget-control-equipment ',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                            {
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' onclick = 'Planing(" + '"' + row.BUDGET_CODE + '"' + "," + '"' + row.MODEL + '"' + ")' class='btn btn-primary btn-xs'><i class='fa fa-calendar'></i>Planing</button>"
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' onclick = 'DeleteEqiptment(" + '"' + row.BUDGET_CODE + '"' + "," + '"' + row.MODEL + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-trash'></i>Delete</button>"
                                }
                            },
                          { "data": "MODEL" },
                          { "data": "BUDGET_CODE" },
                          { "data": "BUDGET_TOTAL" },
                            {
                                "data": function (row, type, val, meta) {

                                    var num = parseFloat(row.M01P);
                                    if (num > 0) {

                                        return num.toFixed(1);
                                    }
                                    else {
                                        return 0;
                                    }
                                }
                            },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M01A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M01C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M02P);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M02A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M02C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M03P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M03A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M03C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M04P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M04A);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M04C);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M05P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M05A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M05C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M06P);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M06A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M06C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M07P);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                       {
                           "data": function (row, type, val, meta) {

                               var num = parseFloat(row.M07A);
                               if (num > 0) {

                                   return num.toFixed(1);
                               }
                               else {
                                   return 0;
                               }
                           }
                       },
                       {
                           "data": function (row, type, val, meta) {

                               var num = parseFloat(row.M07C);
                               if (num > 0) {

                                   return num.toFixed(1);
                               }
                               else {
                                   return 0;
                               }
                           }
                       },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M08P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M08A);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M08C);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M09P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M09A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M09C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M10P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M10A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M10C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M11P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M11A);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M11C);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                           {
                               "data": function (row, type, val, meta) {

                                   var num = parseFloat(row.M12P);
                                   if (num > 0) {

                                       return num.toFixed(1);
                                   }
                                   else {
                                       return 0;
                                   }
                               }
                           },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M12A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M12C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },

                        ],
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataEP() {
            $.ajax({
                type: "POST",
                url: "ViewBudget.aspx/AjaxGetDataBudgetControlEP",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {

                },

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#exampleEP').DataTable({
                        destroy: true,
                        responsive: true,
                        "orderable": false,
                        scrollX: true,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'budget-control-expend',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                          {
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' onclick = 'PlaningEP(" + '"' + row.BUDGET_CODE + '"' + "," + '"' + row.YEAR_BUDGET + '"' + "," + '"' + row.MODEL + '"' + ")' class='btn btn-primary btn-xs'><i class='fa fa-calendar'></i>Planing</button>"
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' onclick = 'DeleteExpend(" + '"' + row.BUDGET_CODE + '"' + "," + '"' + row.MODEL + '"' + "," + '"' + row.YEAR_BUDGET + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-trash'></i>Delete</button>"
                                }
                            },
                          { "data": "YEAR_BUDGET" },
                          { "data": "MODEL" },
                          { "data": "BUDGET_CODE" },
                          { "data": "BUDGET_TOTAL" },
                           {
                               "data": function (row, type, val, meta) {

                                   var num = parseFloat(row.M01P);
                                   if (num > 0) {

                                       return num.toFixed(1);
                                   }
                                   else {
                                       return 0;
                                   }
                               }
                           },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M01A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M01C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M02P);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M02A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M02C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M03P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M03A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M03C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M04P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M04A);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M04C);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M05P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M05A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M05C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M06P);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M06A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M06C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M07P);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                       {
                           "data": function (row, type, val, meta) {

                               var num = parseFloat(row.M07A);
                               if (num > 0) {

                                   return num.toFixed(1);
                               }
                               else {
                                   return 0;
                               }
                           }
                       },
                       {
                           "data": function (row, type, val, meta) {

                               var num = parseFloat(row.M07C);
                               if (num > 0) {

                                   return num.toFixed(1);
                               }
                               else {
                                   return 0;
                               }
                           }
                       },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M08P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M08A);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M08C);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M09P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M09A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M09C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M10P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M10A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M10C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M11P);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M11A);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M11C);
                                  if (num > 0) {

                                      return num.toFixed(1);
                                  }
                                  else {
                                      return 0;
                                  }
                              }
                          },
                           {
                               "data": function (row, type, val, meta) {

                                   var num = parseFloat(row.M12P);
                                   if (num > 0) {

                                       return num.toFixed(1);
                                   }
                                   else {
                                       return 0;
                                   }
                               }
                           },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M12A);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                         {
                             "data": function (row, type, val, meta) {

                                 var num = parseFloat(row.M12C);
                                 if (num > 0) {

                                     return num.toFixed(1);
                                 }
                                 else {
                                     return 0;
                                 }
                             }
                         },
                        ],
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }


        Dropzone.autoDiscover = false;
        var myDropzone = "";
        function setDrop() {


            myDropzone = new Dropzone("#mydropzone", {
               // url: "PlaningBudget.aspx/Ajaxtest",
                url:"Handler1.ashx",
               //  paramName: "file",
              //  params: { 'files': 'file' },
                maxFilesize: 50,
                maxFiles: 1,
                acceptedFiles: ".xlsx",

                init: function () {
                    this.on('addedfile', function () {
                        if (typeof prevFile !== "undefined") {
                            this.removeFile(prevFile);
                        }
                    });
                    this.on("success", function (file, responseText) {
                        prevFile = file;


                        alert(responseText);

                        bindData();
                        //$("#modelCreateReport").modal('toggle');

                        //setDetailProblem($("#txtP_ID").val());

                    });
                    this.on('error', function (file, response) {
                       // alert(response);
                        myDropzone.removeFile(file);

                    });

                }

            });



        } 
       
        var myDropzone2 = "";
        function setDrop2() {


            myDropzone2 = new Dropzone("#mydropzone2", {
                // url: "PlaningBudget.aspx/Ajaxtest",
                url: "Handler2.ashx",
                //  paramName: "file",
                //  params: { 'files': 'file' },
                maxFilesize: 50,
                maxFiles: 1,
                acceptedFiles: ".xlsx",

                init: function () {
                    this.on('addedfile', function () {
                        if (typeof prevFile !== "undefined") {
                            this.removeFile(prevFile);
                        }
                    });
                    this.on("success", function (file, responseText) {
                        prevFile = file;


                        alert(responseText);

                        bindDataEP();
                        //$("#modelCreateReport").modal('toggle');

                        //setDetailProblem($("#txtP_ID").val());

                    });
                    this.on('error', function (file, response) {
                        // alert(response);
                        myDropzone.removeFile(file);

                    });

                }

            });



        }
        $(document).ready(function () {
            if (sessionStorage.Brand != "Admin" && sessionStorage.Brand != "J4" && sessionStorage.Brand != "M1") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            setDrop();
            setDrop2();
            
            bindData(); 
            $('body').on('click', '#btnPlaningExpend', function () {
                var tempData = {};
                $.extend(tempData, {
                    BUDGET_CODE: ($("#txtBUDGET_CODE_EP").val()),
                    YEAR_BUDGET: ($("#txtYEAR_BUDGET_EP").val()),
                    MODEL: ($("#txt_MODEL").val()),
                    M01P: ($("#txtJanEP").val()),
                    M02P: ($("#txtFebEP").val()),
                    M03P: ($("#txtMarEP").val()),
                    M04P: ($("#txtAprEP").val()),
                    M05P: ($("#txtMayEP").val()),
                    M06P: ($("#txtJunEP").val()),
                    M07P: ($("#txtJulEP").val()),
                    M08P: ($("#txtAugEP").val()),
                    M09P: ($("#txtSepEP").val()),
                    M10P: ($("#txtOctEP").val()),
                    M11P: ($("#txtNovEP").val()),
                    M12P: ($("#txtDecEP").val())
                   
                }); 
                $.ajax({
                    type: "POST",
                    url: "PlaningBudget.aspx/AjaxPlaningBudgetExpend",
                    data: "{EntityBudget: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    beforeSend: function () {
                       
                    },
                    success: function (response) {
                        var _data = response.d; 
                        if (_data == "true")
                        { 
                            bindDataEP();
                            $('#modalmenuExpend').modal("toggle");
                            alert("Planing Budget Success !!!!!");
                        }
                        
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                    }
                });

            }); 
            $('body').on('click', '#btnPlaningEquipment', function () {
                var tempData = {};
                $.extend(tempData, {
                    BUDGET_CODE: ($("#txtBUDGET_CODE").val()),
                    Model: ($("#txtModel").val()),
                    M01P: ($("#txtJan").val()),
                    M02P: ($("#txtFeb").val()),
                    M03P: ($("#txtMar").val()),
                    M04P: ($("#txtApr").val()),
                    M05P: ($("#txtMay").val()),
                    M06P: ($("#txtJun").val()),
                    M07P: ($("#txtJul").val()),
                    M08P: ($("#txtAug").val()),
                    M09P: ($("#txtSep").val()),
                    M10P: ($("#txtOct").val()),
                    M11P: ($("#txtNov").val()),
                    M12P: ($("#txtDec").val())

                });

                $.ajax({
                    type: "POST",
                    url: "PlaningBudget.aspx/AjaxPlaningBudgetEquipment",
                    data: "{EntityBudget: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    beforeSend: function () {

                    },
                    success: function (response) {
                        var _data = response.d;
                        if (_data == "true") {

                            bindData();
                            $('#modalRepair').modal("toggle");
                            alert("Planing Budget Success !!!!!");
                        }

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                    }
                });
            });


            $('body').on('click', '#btnCreateBG', function () {
                setModel();
                setYear();
                $('#modalAddBGControl').modal();
            });
            $('body').on('click', '#menuExpend', function () {
                bindDataEP();
            });


            $('body').on('click', '#menuEquipment', function () {
                bindData();
            });
            $('body').on('click', '#btnCreateBGEP', function () { 
                setYearEP();
                $('#modalAddBGEPControl').modal();
            });

            $('body').on('click', '#btnSaveBG', function () {
                $.ajax({
                    type: "POST",
                    url: "PlaningBudget.aspx/AjaxSetBudgetCode",
                    data: '{_Model: "' + $("#ddlModel").val() + '",BudgedCode: "' + $("#ddlBG").val() + '",Year: "' + $("#ddlYear").val() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    beforeSend: function () {
                        
                    },
                    success: function (response) {
                        var _data = response.d;
                        //_data = $.parseJSON(_data);
                       
                        if (_data == "true") {
                            bindData();
                            $('#modalAddBGControl').modal("toggle");
                        }
                        
                        else {

                            alert(_data);


                            
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                    }
                });
            });
            $('body').on('click', '#btnSaveBGEP', function () {

                if (validationExpend())
                {
                    $.ajax({
                        type: "POST",
                        url: "PlaningBudget.aspx/AjaxSetBudgetCodeEP",
                        data: '{_Model: "' + $("#ddlModelEP").val() + '",BudgedCode: "' + $("#txtSubledger").val() + '",Year: "' + $("#ddlYearEP").val() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var _data = response.d;
                            //_data = $.parseJSON(_data);

                            if (_data == "true") {
                                bindDataEP();
                                $('#modalAddBGEPControl').modal("toggle");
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

               
            });

            $("#ddlModel").change(function () {
                setBG($("#ddlModel").val());
            });



        });


       
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Control Budget <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="row">
        <ul class="nav nav-tabs" role="tablist">
            <li role="presentation" class="active"><a href="#home" aria-controls="home" id="menuEquipment" role="tab" data-toggle="tab">Equipment Control </a></li>
            <li role="presentation"><a href="#profile" aria-controls="profile" role="tab" id="menuExpend" data-toggle="tab">Expense Control </a>
            </li>

        </ul>
        <div class="tab-content">
            <div role="tabpanel" class="tab-pane active" id="home">
                <br />
                <div class="row">
                    <div class="col-md-4">
                        <div class="form-group">
                            <label><i class="fa fa-pencil"></i> </label>
                            <span class="btn btn-primary" id="btnCreateBG"><i class="fa fa-plus-circle"></i>Create Budget Control</span>
                        </div>
                    </div>


                </div>
                <div class="row">

                    <div class="col-md-3">
                        <div class="form-group">
                            <label><i class="fa fa-pencil"></i> Drop files budget control here to upload.  </label>
                            <div id="mydropzone" method="post" class="dropzone"></div>
                        </div>
                    </div>

                </div>


                <br />
                <div class="table-responsive">
                    <table id="example" class="table table-striped table-bordered table-hover" style="font-size: 12px">
                        <thead>
                            <tr id="t1">
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th colspan="3" style="text-align: center">Jan</th>
                                <th colspan="3" style="text-align: center">Feb</th>
                                <th colspan="3" style="text-align: center">Mar</th>
                                <th colspan="3" style="text-align: center">Apr</th>
                                <th colspan="3" style="text-align: center">May</th>
                                <th colspan="3" style="text-align: center">Jun</th>
                                <th colspan="3" style="text-align: center">Jul</th>
                                <th colspan="3" style="text-align: center">Aug</th>
                                <th colspan="3" style="text-align: center">Sep</th>
                                <th colspan="3" style="text-align: center">Oct</th>
                                <th colspan="3" style="text-align: center">Nov</th>
                                <th colspan="3" style="text-align: center">Dec</th>
                            </tr>
                            <tr>
                                <th></th>
                                <th></th>
                                <th class="no-sort">Budget Name</th>
                                <th class="no-sort">Code</th>
                                <th class="no-sort">Total</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>

                            </tr>
                        </thead>

                    </table>
                </div>



            </div>
            <div role="tabpanel" class="tab-pane" id="profile">
                <br />
              

                  <div class="row">
                    <div class="col-md-4">
                        <div class="form-group">
                            <label><i class="fa fa-pencil"></i> </label>
                            <span class="btn btn-primary" id="btnCreateBGEP"><i class="fa fa-plus-circle"></i>Create Budget Control</span>
                        </div>
                    </div>


                </div>
                 <div class="row">

                    <div class="col-md-3">
                        <div class="form-group">
                            <label><i class="fa fa-pencil"></i> Drop files budget control here to upload.  </label>
                            <div id="mydropzone2" method="post" class="dropzone"></div>
                        </div>
                    </div>

                </div>
                <div class="table-responsive">
                    <table id="exampleEP" class="table table-striped table-bordered table-hover" style="font-size: 12px">
                        <thead>
                            <tr>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th></th>
                                <th colspan="3" style="text-align: center">Jan</th>
                                <th colspan="3" style="text-align: center">Feb</th>
                                <th colspan="3" style="text-align: center">Mar</th>
                                <th colspan="3" style="text-align: center">Apr</th>
                                <th colspan="3" style="text-align: center">May</th>
                                <th colspan="3" style="text-align: center">Jun</th>
                                <th colspan="3" style="text-align: center">Jul</th>
                                <th colspan="3" style="text-align: center">Aug</th>
                                <th colspan="3" style="text-align: center">Sep</th>
                                <th colspan="3" style="text-align: center">Oct</th>
                                <th colspan="3" style="text-align: center">Nov</th>
                                <th colspan="3" style="text-align: center">Dec</th>
                            </tr>
                            <tr id="tbl_header2">
                                <th></th>
                                <th></th>
                                <th class="no-sort">Year</th>
                                <th class="no-sort">Pay</th>
                                <th class="no-sort">Code</th>
                                <th class="no-sort">Total</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">Est</th>
                                <th class="no-sort">A</th>

                            </tr>

                        </thead>
                    </table>
                </div>


            </div>
        </div>
    </div>

    <div id="modalRepair" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    Planing Budget Equipment !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                </div>
                <div class="modal-body">
                    <div id="loading-always" class="loading-div">

                        <div class="form-horizontal">

                            <table style="width: 100%">
                                <tr style="width: 50%">
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-3 control-label">Subledger :</label>
                                            <div class="col-sm-9">
                                                <input id="txtBUDGET_CODE" type="text" readonly="readonly" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>

                                </tr>
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-3 control-label">Model :</label>
                                            <div class="col-sm-9">
                                                <input id="txtModel" readonly="readonly" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>

                                </tr>
                                <tr>
                                    <td></td>
                                </tr>
                            </table>



                            <table style="width: 100%">
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jan :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJan" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Feb :</label>
                                            <div class="col-sm-10">
                                                <input id="txtFeb" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Mar :</label>
                                            <div class="col-sm-10">
                                                <input id="txtMar" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Apr :</label>
                                            <div class="col-sm-10">
                                                <input id="txtApr" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">May :</label>
                                            <div class="col-sm-10">
                                                <input id="txtMay" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jun :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJun" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jul :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJul" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Aug :</label>
                                            <div class="col-sm-10">
                                                <input id="txtAug" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Sep :</label>
                                            <div class="col-sm-10">
                                                <input id="txtSep" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Oct :</label>
                                            <div class="col-sm-10">
                                                <input id="txtOct" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Nov :</label>
                                            <div class="col-sm-10">
                                                <input id="txtNov" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Dec :</label>
                                            <div class="col-sm-10">
                                                <input id="txtDec" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </table>

                        </div>

                        <div class="modal-footer">
                            <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                            <button type="button" id="btnPlaningEquipment" class="btn btn-primary">Save</button>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="modalmenuExpend" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    Planing Budget Expend !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                </div>
                <div class="modal-body">
                    <div id="loading-always3" class="loading-div">



                        <div class="form-horizontal ">


                            <table style="width: 100%">
                                <tr style="width: 50%">
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-4 control-label">Subledger :</label>
                                            <div class="col-sm-8">
                                                <input id="txtBUDGET_CODE_EP" type="text" readonly="readonly" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-4 control-label">File :</label>
                                            <div class="col-sm-8">
                                                <input type="file" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>

                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-4 control-label">Year :</label>
                                            <div class="col-sm-8">
                                                <input id="txtYEAR_BUDGET_EP" readonly="readonly" class="form-control" style="width: 40%" />
                                                <input id="txt_MODEL" readonly="readonly" class="form-control" style="width: 40%" />
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-3 control-label"></label>
                                            <div class="col-sm-9">
                                                <button id="btnUploadBGEp" class="btn btn-default"><i class="fa fa-upload"></i>Upload</button>

                                            </div>
                                        </div>

                                    </td>
                                </tr>
                            </table>

                            <table style="width: 100%">
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jan :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJanEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Feb :</label>
                                            <div class="col-sm-10">
                                                <input id="txtFebEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Mar :</label>
                                            <div class="col-sm-10">
                                                <input id="txtMarEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Apr :</label>
                                            <div class="col-sm-10">
                                                <input id="txtAprEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">May :</label>
                                            <div class="col-sm-10">
                                                <input id="txtMayEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jun :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJunEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jul :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJulEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Aug :</label>
                                            <div class="col-sm-10">
                                                <input id="txtAugEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Sep :</label>
                                            <div class="col-sm-10">
                                                <input id="txtSepEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Oct :</label>
                                            <div class="col-sm-10">
                                                <input id="txtOctEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Nov :</label>
                                            <div class="col-sm-10">
                                                <input id="txtNovEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Dec :</label>
                                            <div class="col-sm-10">
                                                <input id="txtDecEP" onkeypress="return isNumberKey(event)" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </table>

                        </div>

                        <div class="modal-footer">
                            <button type="button" id="btncloseEP" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                            <button type="button" id="btnPlaningExpend" class="btn btn-primary">Save</button>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="modalAddBGControl" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    Planing Budget Equipment !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                </div>
                <div class="modal-body">
                    <div id="loading-always1" class="loading-div">

                        <div class="form-horizontal ">



                            <table style="width: 100%">
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Budget Name :</label>
                                            <div class="col-sm-10">


                                                <select id="ddlModel" style="width: 50%" class="btn btn-default">
                                                </select>

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">BGCode :</label>
                                            <div class="col-sm-10">
                                                <select id="ddlBG" style="width: 50%" class="btn btn-default">
                                                </select>


                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Budget Year :</label>
                                            <div class="col-sm-10">
                                                <select id="ddlYear" style="width: 50%" class="btn btn-default">
                                                </select>


                                            </div>
                                        </div>

                                    </td>

                                </tr>
                            </table>

                        </div>

                        <div class="modal-footer">
                            <button type="button" id="btncloseBG" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                            <button type="button" id="btnSaveBG" class="btn btn-primary">Save</button>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <div id="modalAddBGEPControl" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    Planing Budget Expend !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                </div>
                <div class="modal-body">
                    <div id="loading-always2" class="loading-div">

                        <div class="form-horizontal ">

                            <table style="width: 100%">
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Pay :</label>
                                            <div class="col-sm-10">


                                                <select id="ddlModelEP" style="width: 50%" class="btn btn-default">
                                                </select>

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Subledger :</label>
                                            <div class="col-sm-10">
                                                <input type="text" id="txtSubledger" class="form-control" style="width: 30%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Budget Year :</label>
                                            <div class="col-sm-10">
                                                <select id="ddlYearEP" style="width: 50%" class="btn btn-default">
                                                </select>


                                            </div>
                                        </div>

                                    </td>

                                </tr>
                            </table>

                        </div>

                        <div class="modal-footer">
                            <button type="button" id="btncloseBGEP" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                            <button type="button" id="btnSaveBGEP" class="btn btn-primary">Save</button>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
