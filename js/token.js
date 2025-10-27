function refesh_token() {
    var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>';


    var request_refeshToken = null;
    var token_new = null;
    let userString = sessionStorage.getItem('user');
    let user = JSON.parse(userString);
    request_refeshToken =
    {
        AccessToken: user.accessToken,
        RefreshToken: user.refreshToken,
        expiry: user.expiry
    };
    $.ajax({
        type: "POST", // ส่ง request แบบ POST
        url: URLAPI + "login/refresh", // URL ของ API endpoint ที่ต้องการเรียกใช้
        data: JSON.stringify(request_refeshToken), // ส่งข้อมูลแบบ JSON
        contentType: "application/json; charset=utf-8", // ระบุ content type
        async: false,
        success: function (res) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
            // token = res.token; // แสดงผลลัพธ์จาก API ใน console
            //  sessionStorage.Token = token;

            token_new =
            {
                accessToken: res.accessToken,
                refreshToken: res.refreshToken,
                expiry: res.expiry
            };
            let userString = JSON.stringify(token_new);
            sessionStorage.setItem('user', userString);

        },
        error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
            alert("request api error :" + t + u); // แสดง error message ใน console

            return false;

        }
    });

}