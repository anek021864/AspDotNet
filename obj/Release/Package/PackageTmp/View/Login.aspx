<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Login" %>

<meta http-equiv="X-UA-Compatible" content="IE=10" />
<meta name="viewport" content="width=device-width, initial-scale=1">
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login V2.20</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
</head>
<body>
    <div class="modal" tabindex="-1" role="dialog" id="modalWelcom">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title " style="font-weight: bold; font-size: 20px"><i class="fa fa-child"></i>Welcom to Jig Control Online </h5>

                </div>
                <div class="modal-body" style="text-align: center">

                    <div class="card" style="width: 30rem; width: 100%">
                        <img class="card-img-top img-thumbnail animated zoomIn" id="imgPic" src="..." alt="Card image cap" width="200" height="200">
                        <div class="card-body" style="color: #ff0000">
                            <br />
                            <p class="card-text animated flash" id="name" style="font-size: 20px; font-weight: bold; color: #337ab7"></p>
                            <p class="card-text animated flash" id="position" style="font-size: 20px; font-weight: bold; color: #337ab7">Brand :</p>
                            <p class="card-text animated flash" id="department" style="font-size: 20px; font-weight: bold; color: #337ab7">Department :</p>
                            <p class="card-text animated flash" id="WC" style="font-size: 20px; font-weight: bold; color: #337ab7">WC :</p>
                            <br />

                            <input class="btn btn-primary" id="btnWelcome" data-dismiss="modal" style="font-size: 20px; font-weight: bold" type="submit" value="Go to Homepage" />
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>


    <div class="limiter">
        <div class="container-login100">
            <div class="wrap-login100">
                <div class="login100-form-title" style="background-image: url('../images/bg-01.jpg');">
                    <span class="login100-form-title-1">Jig Control Online V2.20 Sign In
                    </span>
                </div>

                <form class="login100-form validate-form">
                    <div class="wrap-input100 validate-input m-b-26" data-validate="Username is required">
                        <span class="label-input100">Username</span>
                        <input class="input100" type="text" name="username" placeholder="Enter username" id="txtEmpno">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="wrap-input100 validate-input m-b-18" data-validate="Password is required">
                        <span class="label-input100">Password</span>
                        <input class="input100" type="password" name="pass" placeholder="Enter password" id="txtPassword">
                        <span class="focus-input100"></span>
                    </div>

                    <div class="flex-sb-m w-full p-b-30">
                        <%-- <div class="contact100-form-checkbox">
                            <input class="input-checkbox100" id="ckb1" type="checkbox" name="remember-me">
                            <label class="label-checkbox100" for="ckb1">
                                Remember me
                            </label>
                        </div>--%>

                        <div>
                            <a id="forgetPassword" href="#" class="btn-face m-b-10">
                                <i class="fa fa-unlock-alt"></i>
                                Forget Password
                            </a>
                        </div>
                        <div>
                            <a href="Register.aspx" class="btn-google m-b-10">
                                <i class="fa fa-registered"></i>
                                Register
                            </a>
                        </div>
                    </div>

                    <div class="container-login100-form-btn">
                        <button id="btnLogin" type="submit" class="login100-form-btn">Login</button>

                    </div>
                </form>
            </div>
        </div>
    </div>


    <div id="modalAccess" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/Accress/block.png" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">
                        ท่านได้เข้าสู้ระบบแบบไม่ถูกต้อง กรุณากลับไปที่หน้า Login !!!!! ...
                            <button type="button" id="btngotoLogin" class="btn btn-danger" data-toggle="modal"><i class="fa fa-registered"></i>&nbsp;กลับสู่หน้า Login</button>
                    </p>

                </div>
            </div>

        </div>
    </div>
    <link rel="icon" type="image/png" href="../images/icons/favicon.ico" />
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../vendor/bootstrap/css/bootstrap.min.css">
    <!--===============================================================================================-->
    <link href="../../vendor/font-awesome/css/font-awesome.min.css" rel="stylesheet" type="text/css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../fonts/Linearicons-Free-v1.0.0/icon-font.min.css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../vendor/animate/animate.css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../vendor/css-hamburgers/hamburgers.min.css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../vendor/animsition/css/animsition.min.css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../vendor/select2/select2.min.css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../vendor/daterangepicker/daterangepicker.css">
    <!--===============================================================================================-->
    <link rel="stylesheet" type="text/css" href="../../css/util.css">
    <link rel="stylesheet" type="text/css" href="../../css/main.css">
    <!--===============================================================================================-->
    <script src="../../vendor/jquery/jquery.min.js"></script>
    <!--===============================================================================================-->
    <link href="../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <!--===============================================================================================-->
    <script src="../../vendor/bootstrap/js/popper.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap.min.js"></script>
    <!--===============================================================================================-->
    <script src="../vendor/select2/select2.min.js"></script>
    <!--===============================================================================================-->
    <script src="vendor/daterangepicker/moment.min.js"></script>
    <script src="vendor/daterangepicker/daterangepicker.js"></script>
    <!--===============================================================================================-->
    <script src="vendor/countdowntime/countdowntime.js"></script>
    <!--===============================================================================================-->
    <script src="js/main.js"></script>
    <script src="../Scripts/toastr.js"></script>
    <!--===============================================================================================-->

    <!--===============================================================================================-->
    <link href="../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <!--===============================================================================================-->
    <script src="../../vendor/bootstrap/js/popper.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap.min.js"></script>
    <!--===============================================================================================-->
    <script src="vendor/select2/select2.min.js"></script>
    <!--===============================================================================================-->
    <script src="vendor/daterangepicker/moment.min.js"></script>
    <script src="vendor/daterangepicker/daterangepicker.js"></script>
    <!--===============================================================================================-->
    <script src="vendor/countdowntime/countdowntime.js"></script>
    <!--===============================================================================================-->
    <script src="js/main.js"></script>
    <script src="../Scripts/toastr.js"></script>

    <script type="text/javascript" charset="utf-8">


        var linkImage;

        function ValidFromForget() {
            if ($("#txtEmpno").val() == "") {
                $("#txtEmpno").focus();
                toastr.error("กรุณาป้อน EMPNO!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function ValidFrom() {
            if ($("#txtEmpno").val() == "") {
                $("#txtEmpno").focus();
                toastr.error("กรุณาป้อน EMPNO!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtPassword").val() == "") {
                $("#txtPassword").focus();
                toastr.error("กรุณาป้อน Password!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function Login() {

            $.ajax({
                type: "POST",
                url: "Login.aspx/AjaxCheckLogin",
                data: '{Empno: "' + $("#txtEmpno").val() + '",Password: "' + $("#txtPassword").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    $("#modalMsgLoading").modal('toggle');
                    var login = response.d;
                    login = $.parseJSON(login);

                    if (login.length > 0) {
                        $.each(login, function (login, value) {
                            sessionStorage.Empno = value.EMPNO;
                            //sessionStorage.Password = value.PASSWORD;
                            sessionStorage.WC = value.WC_CODE;
                            sessionStorage.Depcode = value.DEPT_CODE;
                            sessionStorage.Department = value.DEPT_ABB_NAME;
                            sessionStorage.Brand = value.BRAND;
                            sessionStorage.BrandID = value.POSITION_ID;
                            sessionStorage.Welcome = value.SALUTATION + "." + value.FIRST_NAME + " " + value.LAST_NAME;
                            sessionStorage.Picture = "../../images/Member/" + value.PICTURE;
                            sessionStorage.Email = value.EMAIL;
                            sessionStorage.Position = value.POSITION;
                            sessionStorage.DivCls = value.DIV_CLS;
                            sessionStorage.Name = value.FIRST_NAME;
                            sessionStorage.Team = value.TEAM;
                        });

                        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                         const data = {
                             Empno: $("#txtEmpno").val(),
                             Password: $("#txtPassword").val()
                         };

                         var token_new = null;
                         $("#modalMsgLoading").modal({
                             backdrop: 'static',
                             keyboard: false
                         });
                         $.ajax({
                             type: "POST", // ส่ง request แบบ POST
                             url: URLAPI + "login/Token", // URL ของ API endpoint ที่ต้องการเรียกใช้
                             data: JSON.stringify(data), // ส่งข้อมูลแบบ JSON
                             contentType: "application/json; charset=utf-8", // ระบุ content type
                             async: false,
                             success: function (res) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                                 // token = res.token; // แสดงผลลัพธ์จาก API ใน console
                                 //  sessionStorage.Token = token;

                                 token_new =
                                 {
                                     accessToken: res.accessToken,
                                     refreshToken: res.refreshToken,
                                     expiry: res.expiry,
                                     brand: res.brand,
                                     name: res.name,
                                     fac: ""
                                 };
                                 let token = JSON.stringify(token_new);
                                 document.cookie = "token=" + token + ";   expires=session; path=/";



                                 //let userString = JSON.stringify(token_new);
                                 //sessionStorage.setItem('user', userString);



                                 $("#name").append(sessionStorage.Welcome);
                                 $("#position").append(sessionStorage.Brand);
                                 $("#department").append(sessionStorage.Department);
                                 $("#WC").append(sessionStorage.WC);
                                 $("#imgPic").attr("src", sessionStorage.Picture);
                                 $("#modalMsgLoading").modal('toggle');
                                 $('#modalWelcom').modal({
                                     backdrop: 'static',
                                     keyboard: false
                                 });
                             },
                             error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                                 alert("request api error :" + t + u); // แสดง error message ใน console
                                 $("#name").append(sessionStorage.Welcome);
                                 $("#position").append(sessionStorage.Brand);
                                 $("#department").append(sessionStorage.Department);
                                 $("#WC").append(sessionStorage.WC);
                                 $("#imgPic").attr("src", sessionStorage.Picture);
                                 $('#modalWelcom').modal({
                                     backdrop: 'static',
                                     keyboard: false
                                 });
                                 return false;

                             }
                         });







                     }
                     else {
                         toastr.error("Username or Password is incorrect!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                     alert(errorThrown + "----" + textStatus + "-----" + XMLHttpRequest);
                 }

             });

        }


        function MessageBox(Message) {
            alert(Message);
        }




        $(document).ready(function () {
            sessionStorage.clear();
            var ba = ["Chrome", "IE", "Edg"]
            var b, ua = navigator.userAgent;
            for (var i = 0; i < ba.length; i++) {
                if (ua.indexOf(ba[i]) > -1) {
                    b = ba[i];
                    break
                }
            }

            $('body').on('click', '#forgetPassword', function () {
                if (!ValidFromForget()) {
                    return false;
                }
                else {
                    $.ajax({
                        type: "POST",
                        url: "Login.aspx/AjaxForgetPassword",
                        data: '{EmpNo: "' + $("#txtEmpno").val() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        sync: false,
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
                            if (_data == "True") {
                                toastr.success("ระบบได้ส่ง Password ไปที่ Email ของท่านแล้ว กรุณาตรวจสอบครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
                            else {
                                toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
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
                            alert(errorThrown + "----" + textStatus + "-----" + XMLHttpRequest);
                        }
                    });
                }
            });
            $('body').on('click', '#btnLogin', function () {
                if (b == "IE") {
                    alert("Can not start application on internet explorer. Please start application on microsoft adge !!!");
                    Login();
                    return false;
                }
                else {
                    if (!ValidFrom()) {
                        return false;
                    }
                    Login();
                    return false;
                }
            });
            $('body').on('click', '#btnWelcome', function () {
                var urlLink = window.location.search;
                const urlParams = new URLSearchParams(urlLink);
                getUrl = urlParams;
                var path = urlParams.get('path');
                if (path != null) {
                    window.location = "../../" + path;
                }
                else {
                    window.location = "../../View/Index.aspx";
                }
            });
        });
    </script>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                    <br />


                </div>
            </div>

        </div>
    </div>
</body>
</html>
