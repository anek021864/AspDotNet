<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ModifyStep1.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Modify.ModifyStep1" %>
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
      <h2><i class="fa fa-qrcode"></i> <i> ระบบรับ Jig/Tool (Production Engineering Jig) </i></h2>
      <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group"> 
                    <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;"> 
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
     <div id="modalInputDate" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="rowsID"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body"> 
                         <input id="txtDateJudment" type="text"  class="form-control"/> 
                    <br />
                         <button type="button" id="btnSave" class="btn btn-success" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;Input</button>
                </div>
            </div>

        </div>
    </div>

     <div class="row">
       
          <h3> <i>รายการ Jig ที่ต้องการ Modify : <span class="badge" style="background-color:#ae1414;color:#ffffff" id="countScan">0</span>  รายการ </i></h3>
         <button type="button" id="btnReceive" class="btn btn-success" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;Modify Jig/Tool</button>
          <button type="button" id="btnCancel" class="btn btn-default" data-toggle="modal"><i class="fa fa-times-circle"></i>&nbsp;ยกเลิก(Cancel)</button>
        <!-- /.col-lg-12 -->
    
        <table class="table table-bordered">
        <thead>
            <tr>
                <th style="width:5%"></th>
                <th>ID</th>
                <th>JigName</th>
                <th>JigCode</th>
                <th>Rev</th>
                <th>JUDGMENT</th>
                <th></th>

            </tr>
        </thead>
        <tbody id="tbbeforeRegister">
        </tbody>
    </table>
     </div>
</asp:Content>
