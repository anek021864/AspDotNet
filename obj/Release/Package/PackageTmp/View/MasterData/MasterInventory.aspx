<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterInventory.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterInventory" %>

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
        $(document).ready(function () {
            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="alert alert-success">
        <h4>ระบบจัดการ Inventory</h4>
    </div>
    <table style="width: 100%; display: none" class="table table-responsive">
        <tr>
            <td style="text-align: left">Import file inventory function 1
            </td>

        </tr>

        <tr>
            <td style="text-align: left">
                <asp:FileUpload ID="FileUpload11" runat="server" CssClass="btn btn-default" />
            </td>
        </tr>
        <tr>
            <td style="text-align: left">
                <asp:LinkButton ID="BtnImportFile" runat="server" class="btn btn-primary" OnClick="BtnImportFile_Click"><i class="fa fa-upload"></i> Import FileLinkButton</asp:LinkButton>
        </tr>

    </table>


    <table style="width: 100%; display: none" class="table table-responsive">
        <tr>
            <td style="text-align: left">Import file inventory function 2 --> <a href="../../content/FileTemplete/ScarpJigFormat.xlsx">Download format click</a>
            </td>

        </tr>

        <tr>
            <td style="text-align: left">
                <asp:FileUpload ID="FileUpload21" runat="server" CssClass="btn btn-default" />
            </td>
        </tr>
        <tr>
            <td style="text-align: left">
                <asp:LinkButton ID="BtnImportFileF2" runat="server" class="btn btn-primary" OnClick="BtnImportFileF2_Click"><i class="fa fa-upload"></i> Import FileLinkButton</asp:LinkButton>
        </tr>

    </table>

    <table style="width: 100%" class="table table-responsive">
        <tr>
            <td style="text-align: left">Import file inventory function --> <a href="../../content/FileTemplete/FormatUploadJigIDInventory.xls">Download format click</a>
            </td>

        </tr>

        <tr>
            <td style="text-align: left">
                <asp:FileUpload ID="FileUploadInventory" runat="server" CssClass="btn btn-default" />
            </td>
        </tr>
        <tr>
            <td style="text-align: left">
                <asp:LinkButton ID="btnUploadInventory" runat="server" class="btn btn-primary" OnClick="btnUploadInventory_Click"><i class="fa fa-upload"></i> Import FileLinkButton</asp:LinkButton>
        </tr>

    </table>

    <div class="alert alert-warning"><b>Scrap by file inventory</b></div>
    <table style="width: 100%" class="table table-responsive">
        <tr>
            <td style="text-align: left">Scrap inventory function  --> <a href="../../content/FileTemplete/ScarpJigFormat.xlsx">Download format click</a>
            </td>

        </tr>

        <tr>
            <td style="text-align: left">
                <asp:FileUpload ID="FileUpload3" runat="server" CssClass="btn btn-default" />
            </td>
        </tr>
        <tr>
            <td style="text-align: left">
                <asp:LinkButton ID="btnScrap" runat="server" class="btn btn-primary" OnClick="btnScrap_Click"><i class="fa fa-upload"></i> Import FileLinkButton</asp:LinkButton>
        </tr>

    </table>

</asp:Content>
