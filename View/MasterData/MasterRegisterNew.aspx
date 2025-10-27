<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterRegisterNew.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterRegisterNew" %>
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

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group"> 
                <asp:DropDownList ID="ddlColumn" runat="server"  class="btn btn-default" style="width: 150px">
                       <asp:ListItem Value="0" Text="-- กรุณาเลือก --"></asp:ListItem>
                    <asp:ListItem Value="JIG_NAME" Text="Jig Nane"></asp:ListItem>
                     <asp:ListItem Value="JIG_CODE" Text="Jig Code"></asp:ListItem>
                </asp:DropDownList>
                <div class="input-group custom-search-form"> 
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="enter key......" style="width: 300px"></asp:TextBox>
                    <span class="input-group-btn"> 
                        <asp:LinkButton ID="btnExport" runat="server" CssClass="btn btn-success" > 
                         <i class="fa fa-file"></i>&nbsp;&nbsp;Excel 
                        </asp:LinkButton>
                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
</asp:Content>
