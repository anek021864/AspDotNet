<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ViewBudget.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.ControlBudget.ViewBudget" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.2.1.min.js"></script>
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
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [

                          { "data": "MODEL" },
                          { "data": "BUDGET_CODE" },
                          { "data": "BUDGET_TOTAL" },
                          {
                              "data": function (row, type, val, meta) {

                                  var num = parseFloat(row.M01P);
                                  var est = parseFloat(row.M01A);
                                  var actual = parseFloat(row.M01C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }

                                     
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
                                 var est = parseFloat(row.M02A);
                                 var actual = parseFloat(row.M02C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                  var est = parseFloat(row.M03A);
                                  var actual = parseFloat(row.M03C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M04A);
                                  var actual = parseFloat(row.M04C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M05A);
                                  var actual = parseFloat(row.M05C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                 var est = parseFloat(row.M06A);
                                 var actual = parseFloat(row.M06C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                 var est = parseFloat(row.M07A);
                                 var actual = parseFloat(row.M07C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                  var est = parseFloat(row.M08A);
                                  var actual = parseFloat(row.M08C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M09A);
                                  var actual = parseFloat(row.M09C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M10A);
                                  var actual = parseFloat(row.M10C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M11A);
                                  var actual = parseFloat(row.M11C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                   var est = parseFloat(row.M12A);
                                   var actual = parseFloat(row.M12C);
                                   if (num > 0) {

                                       if (num <= est || num <= actual) {
                                           return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                       }
                                       else {
                                           return num.toFixed(1);

                                       }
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
                            title: 'List_SoftwareControl',
                            spans: true,

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [

                          { "data": "YEAR_BUDGET" },
                          { "data": "MODEL" },
                          { "data": "BUDGET_CODE" },
                          { "data": "BUDGET_TOTAL" },
                         
                           {
                               "data": function (row, type, val, meta) {

                                   var num = parseFloat(row.M01P);
                                   var est = parseFloat(row.M01A);
                                   var actual = parseFloat(row.M01C);
                                   if (num > 0) {

                                       if (num <= est || num <= actual) {
                                           return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                       }
                                       else {
                                           return num.toFixed(1);

                                       }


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
                                 var est = parseFloat(row.M02A);
                                 var actual = parseFloat(row.M02C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                var est = parseFloat(row.M03A);
                                var actual = parseFloat(row.M03C);
                                if (num > 0) {

                                    if (num <= est || num <= actual) {
                                        return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                    }
                                    else {
                                        return num.toFixed(1);

                                    }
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
                                 var est = parseFloat(row.M04A);
                                 var actual = parseFloat(row.M04C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                  var est = parseFloat(row.M05A);
                                  var actual = parseFloat(row.M05C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                 var est = parseFloat(row.M06A);
                                 var actual = parseFloat(row.M06C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                 var est = parseFloat(row.M07A);
                                 var actual = parseFloat(row.M07C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                 var est = parseFloat(row.M08A);
                                 var actual = parseFloat(row.M08C);
                                 if (num > 0) {

                                     if (num <= est || num <= actual) {
                                         return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                     }
                                     else {
                                         return num.toFixed(1);

                                     }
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
                                  var est = parseFloat(row.M09A);
                                  var actual = parseFloat(row.M09C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M10A);
                                  var actual = parseFloat(row.M10C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                  var est = parseFloat(row.M11A);
                                  var actual = parseFloat(row.M11C);
                                  if (num > 0) {

                                      if (num <= est || num <= actual) {
                                          return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                      }
                                      else {
                                          return num.toFixed(1);

                                      }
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
                                   var est = parseFloat(row.M12A);
                                   var actual = parseFloat(row.M12C);
                                   if (num > 0) {

                                       if (num <= est || num <= actual) {
                                           return '<p style="color:#930606" >' + num.toFixed(1); +'</p>'
                                       }
                                       else {
                                           return num.toFixed(1);

                                       }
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
        $(document).ready(function () {

            bindData();
            $('body').on('click', '#menuExpend', function () {
                bindDataEP();
            });
            $('body').on('click', '#menuEquipment', function () {
                bindData();
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Control Budget <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />


  

   

    <div id="modalRepair" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    Planing Budget  !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                </div>
                <div class="modal-body">
                    <div id="loading-always" class="loading-div">

                        <div class="form-horizontal ">

                            <table style="width: 100%">
                                <tr>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jan :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJan" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Feb :</label>
                                            <div class="col-sm-10">
                                                <input id="txtFeb" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Mar :</label>
                                            <div class="col-sm-10">
                                                <input id="txtMar" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Apr :</label>
                                            <div class="col-sm-10">
                                                <input id="txtApr" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">May :</label>
                                            <div class="col-sm-10">
                                                <input id="txtMay" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jun :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJun" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Jul :</label>
                                            <div class="col-sm-10">
                                                <input id="txtJul" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Aug :</label>
                                            <div class="col-sm-10">
                                                <input id="txtAug" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Sep :</label>
                                            <div class="col-sm-10">
                                                <input id="txtSep" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Oct :</label>
                                            <div class="col-sm-10">
                                                <input id="txtOct" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Nov :</label>
                                            <div class="col-sm-10">
                                                <input id="txtNov" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <label for="inputEmail3" class="col-sm-2 control-label">Dec :</label>
                                            <div class="col-sm-10">
                                                <input id="txtDec" type="text" class="form-control" style="width: 80%" />

                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </table>

                        </div>

                        <div class="modal-footer">
                            <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                            <button type="button" id="btnSave" class="btn btn-primary">Save</button>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>


    <ul class="nav nav-tabs" role="tablist">
        <li role="presentation" class="active"><a href="#home" aria-controls="home" id="menuEquipment" role="tab" data-toggle="tab">Equipment Control </a></li>
        <li role="presentation"><a href="#profile" aria-controls="profile" role="tab" id="menuExpend" data-toggle="tab">Expense Control </a></li>

    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="home">
            <br /> 
            <div class="table-responsive">
                <table id="example" class="table table-striped table-bordered table-hover" style="font-size: 12px">
                    <thead>
                        <tr id="tbl_header11">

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
                        <tr id="tbl_header1">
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

                            <%--<th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>
                                <th class="no-sort">P</th>
                                <th class="no-sort">A</th>--%>
                        </tr>

                    </thead>
                </table>
            </div> 
        </div>
        <div role="tabpanel" class="tab-pane" id="profile">
            <br />

            <div class="table-responsive">
                    <table id="exampleEP" class="table table-striped table-bordered table-hover" style="font-size: 12px">

                    <thead>
                        <tr>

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
</asp:Content>
