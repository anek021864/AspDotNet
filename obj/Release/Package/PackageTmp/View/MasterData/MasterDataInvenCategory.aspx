<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterDataInvenCategory.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterDataInvenCategory" %>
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
        Dropzone.autoDiscover = false;
        var myDropzone = "";
        function setDrop() {


            myDropzone = new Dropzone("#mydropzone", {
                // url: "PlaningBudget.aspx/Ajaxtest",
                url: "HandlerMasterInvenCate.ashx",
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
        $(document).ready(function () {
            if (sessionStorage.Brand != "Admin" && sessionStorage.Brand != "J4" && sessionStorage.Brand != "M1") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            setDrop();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <div class="alert alert-success">
        <h4>ระบบจัดการ Inventory category</h4>
    </div>
    <div class="row">
        <div class="col-md-4">
            <div class="form-group">
                <label><i class="fa fa-pencil"></i> 1. Download format.</label>
                 <a class="btn btn-primary btn-sm" href="../../content/FileTemplete/format_cate_inven.xlsx"><i class="fa fa-download"></i> Click</a>
               
            </div>
        </div>


    </div>
    <div class="row">

        <div class="col-md-3">
            <div class="form-group">
                <label><i class="fa fa-pencil"></i> 2. Drop files inventory category here to upload.  </label>
                <div id="mydropzone" method="post" class="dropzone"></div>
            </div>
        </div>

    </div>
</asp:Content>
