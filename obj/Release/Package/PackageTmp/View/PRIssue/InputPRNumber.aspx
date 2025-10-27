<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="InputPRNumber.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.InputPRNumber" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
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

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Issue PR <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>



    <div class="form-group" style="text-align: left">

        <div class="panel panel-default">
            <div class="panel-heading"  style="font-weight:bold">1.PR NUMBER NEW/REP/MODIFY</div>
            <div class="panel-body">
              <div class="form-group">
            <label for="exampleInputFile">File input</label>

            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" Width="400px" />
            <p class="help-block">Please select file.</p>
        </div>

        <asp:Button ID="btnUploadPRNumber" runat="server" Text="Upload" CssClass="btn-danger" OnClick="btnUploadPRNumber_Click" />
        <asp:Button ID="btnRefresh" runat="server" Text="Refresh" CssClass="btn-success" OnClick="btnRefresh_Click" />
            </div>
        </div>

        <div class="panel panel-default">
            <div class="panel-heading" style="font-weight:bold">2.PR NUMBER SPARE PART</div>
            <div class="panel-body">
              <div class="form-group">
            <label for="exampleInputFile">File input</label>

            <asp:FileUpload ID="FileUpload2" runat="server" CssClass="form-control" Width="400px" />
            <p class="help-block">Please select file.</p>
        </div>

        <asp:Button ID="btnUploadPRNumberSpare" runat="server" Text="Upload" CssClass="btn-danger" OnClick="btnUploadPRNumberSpare_Click" />
        <asp:Button ID="Button2" runat="server" Text="Refresh" CssClass="btn-success" OnClick="btnRefresh_Click" />
            </div>
        </div>

       
        <%-- <div class="panel panel-default">
            <div class="panel-heading" style="font-weight:bold">2.PR NUMBER SPARE PART</div>
            <div class="panel-body">
              <div class="form-group">
            <label for="exampleInputFile">File input</label>

            <asp:FileUpload ID="FileUpload3" runat="server" CssClass="form-control" Width="400px" />
            <p class="help-block">Please select file.</p>
        </div>

        <asp:Button ID="btnUploadTemp" runat="server" Text="Upload" CssClass="btn-danger" OnClick="btnUploadTemp_Click" />
        <asp:Button ID="Button3" runat="server" Text="Refresh" CssClass="btn-success" OnClick="btnRefresh_Click" />
            </div>
        </div>--%>

    </div>
    <asp:GridView ID="GridView1" runat="server"></asp:GridView>
    
</asp:Content>
