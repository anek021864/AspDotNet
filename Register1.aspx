<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register1.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Register" %>

<meta http-equiv="X-UA-Compatible" content="IE=10" />
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script lang="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
              && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }

        function comfirm() {


           

            if (document.getElementById('<%=txtEmpNo.ClientID%>').value == "") {

                document.getElementById('<%=txtEmpNo.ClientID%>').focus();
                alert("กรอกข้อมูล รหัสพนักงาน ให้ถูกต้องด้วยครับ");
                return false;

            }
            if (document.getElementById('<%=txtEmpNo.ClientID%>').value.length != 6) {
                document.getElementById('<%=txtEmpNo.ClientID%>').focus();
                alert("กรอกข้อมูล รหัสพนักงาน ต้องมีขนาดเท่ากับ 6 ตัวอักษร");
                return false;
            }

            if (document.getElementById('<%=txtFirstName.ClientID%>').value == "") {
                document.getElementById('<%=txtFirstName.ClientID%>').focus();
                 alert("กรอกข้อมูล First Name ด้วยครับ");
                 return false;
             }
             if (document.getElementById('<%=txtLastName.ClientID%>').value == "") {
                document.getElementById('<%=txtLastName.ClientID%>').focus();
                 alert("กรอกข้อมูล Last Name ด้วยครับ");
                 return false;
             }
             if (document.getElementById('<%=ddlPosition.ClientID%>').value == "0") {
                document.getElementById('<%=ddlPosition.ClientID%>').focus();
                 alert("Select Positiom ด้วยครับ");
                 return false;
             }
             if (document.getElementById('<%=ddlWC.ClientID%>').value == "0") {
                document.getElementById('<%=ddlWC.ClientID%>').focus();
                 alert("Select WC ด้วยครับ");
                 return false;
             }
             if (document.getElementById('<%=ddlDep.ClientID%>').value == "0") {
                document.getElementById('<%=ddlDep.ClientID%>').focus();
                alert("Select Dep ด้วยครับ");
                return false;
            }
            if (document.getElementById('<%=txtPhon.ClientID%>').value == "") {
                document.getElementById('<%=txtPhon.ClientID%>').focus();
                 alert("กรอกข้อมูล Tell ด้วยครับ");
                 return false;
             }
             if (document.getElementById('<%=txtEmail.ClientID%>').value == "") {
                document.getElementById('<%=txtEmail.ClientID%>').focus();
                 alert("กรอกข้อมูล E-Mail ด้วยครับ");
                 return false;
             }

             if (confirm("Are you sure?") == false) {
                 return false;
             }
         }


    </script>

    <title></title>
    <link href="../../vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <form id="form1" runat="server">
        <br />
        <br />
        <div class="container">
            <div class="alert alert-success" role="alert">กรุณากรอก ข้อมูลให้ครบถ้วน ด้วยครับ (โดยระบบจะส่ง User/Password ไปที่ E-mail ของท่าน)</div>
            <div class="alert alert-danger" role="alert">
                <table class="table table-responsive" style="width: 70%">
                    <tr>
                        <td>Salutation</td>
                        <td>:</td>
                        <td>
                            <asp:DropDownList ID="ddlSalutation" runat="server" CssClass="form-control" Width="100px">
                                <asp:ListItem Text="MR" Value="MR"></asp:ListItem>
                                <asp:ListItem Text="MS" Value="MS"></asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td>Emp. No(ไม่ต้องมี C)&nbsp;<span class="glyphicon glyphicon-pencil"></span></td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="txtEmpNo" runat="server" CssClass="form-control" ForeColor="#cc0000" onkeypress="return isNumberKey(event)" MaxLength="6"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>First Name&nbsp;<span class="glyphicon glyphicon-text-color"></span></td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>Last Name&nbsp;<span class="glyphicon glyphicon-text-color"></span></td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td>Position &nbsp;<span class="glyphicon glyphicon-user"></span> </td>
                        <td>:</td>
                        <td>
                            <asp:DropDownList ID="ddlPosition" runat="server" CssClass="form-control" Width="300px"></asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td>WC&nbsp;<span class="glyphicon glyphicon-user"></span> </td>
                        <td>:</td>
                        <td>
                            <asp:DropDownList ID="ddlWC" runat="server" CssClass="form-control" Width="400px" OnSelectedIndexChanged="ddlWC_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>

                        </td>
                    </tr>
                    <tr>
                        <td>Department&nbsp;<span class="glyphicon glyphicon-user"></span> </td>
                        <td>:</td>
                        <td>
                            <asp:DropDownList ID="ddlDep" runat="server" CssClass="form-control" Width="400px"></asp:DropDownList>
                        </td>
                    </tr>
                    <tr>
                        <td>Phon&nbsp;<span class="glyphicon glyphicon-earphone"></span> </td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="txtPhon" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td>E-Mail&nbsp;<span class="glyphicon glyphicon-envelope"></span> </td>
                        <td>:</td>
                        <td>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                        </td>
                    </tr>

                    <tr>
                        <td>Picture&nbsp;<span class="glyphicon glyphicon-picture"></span> </td>
                        <td>:</td>
                        <td>
                            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" accept=".jpg,.jpeg," />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <asp:LinkButton ID="lbtnRegist" runat="server" OnClick="lbtnRegist_Click" OnClientClick="return comfirm()" CssClass="btn btn-primary"><span class="glyphicon glyphicon-registration-mark"></span>Register</asp:LinkButton>
                            <asp:LinkButton ID="lbtnCancel" runat="server" OnClick="lbtnCancel_Click" CssClass="btn btn-danger"><span class="glyphicon glyphicon-remove-sign"></span>Cancel</asp:LinkButton>
                        </td>

                    </tr>
                </table>
            </div>
        </div>


    </form>



   
</body>
</html>
