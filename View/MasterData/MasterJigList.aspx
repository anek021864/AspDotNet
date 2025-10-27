<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterJigList.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterJigList" %>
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
    <table style="width: 100%" class="table table-responsive">
        <tr>
            <td style="text-align: left">Update JigList to system
            </td>

        </tr>
        <tr>
            <td>


                <asp:RadioButtonList ID="RadTabelName" runat="server" RepeatDirection="Horizontal"></asp:RadioButtonList>
            </td>
        </tr>
        <tr>
            <td style="text-align: left">
                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="btn btn-default" />
            </td>
        </tr>
        <tr>
            <td style="text-align: left">
                <asp:Button ID="BtnUploadExcel" runat="server" Text="Upload" OnClick="BtnUploadExcel_Click" CssClass="btn btn-default" />
            </td>
        </tr>

    </table>
</asp:Content>
