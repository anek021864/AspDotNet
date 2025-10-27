var valAccess;
var valRefresh;
var valBrand;
var valName;
var valFac;
function checkToken(Url) {
    var checkToken_ = false;
    $.ajax({
        url: Url +"OperationManualProcess/CheckToken",
        type: 'POST',
        contentType: "application/json; charset=utf-8", // ระบุ content type
        async: false,
        beforeSend: function (xhr) {
         /*   console.log(valAccess);*/
            if (valAccess == null) {
                checkToken_ = true;
            }
        },
        headers: {
             'Authorization': 'Bearer ' + valAccess,
            'Content-Type': 'application/json',
        },
        success: function (res, status, xhr) {



            if (xhr.status == "200") {
              /*  console.log(res);*/
                checkToken_ = true;
                if (checkToken_ == false) {
                    refreshGetToken();
                }

            }

        },
        error: function (error, t, u) {
            if (error.status == "401") {
                checkToken_ = false;
                if (checkToken_ == false) {
                    refreshGetToken(Url);
                }

            } else if (error.status == "404") {

            }
            else {
                alert("request api error :" + t + u);
            }
        }
    });
}
function refreshGetToken(Url) {
    var refresh = false;
    const refreshdata = {
        accessToken: valAccess,
        refreshToken: valRefresh,
        /*expiry: expToken,*/
        brand: valBrand,
        name: valName,
        fac: valFac,
    };
/*    console.log(refreshdata);*/
    $.ajax({
        url: Url+"login/refresh",
        type: 'POST',
        data: JSON.stringify(refreshdata),
        contentType: "application/json; charset=utf-8", // ระบุ content type
        headers: {
            /*     'Authorization': 'Bearer ' + acToken,*/
            'Content-Type': 'application/json',
        },

        async: false,
        beforeSend: function (xhr) {
          
        },
        success: function (res, status, xhr) {
            if (xhr.status == "200") {
               // clearCookie();
                token_new =
                {
                    accessToken: res.accessToken,
                    refreshToken: res.refreshToken,
                    expiry: res.expiry,
                    brand: res.brand,
                    name: res.name,
                    fac : res.fac,

                };
                let token = JSON.stringify(token_new);
                document.cookie = "token=" + token + ";   expires=session; path=/";
                var start = Date.now();
                refresh = true;
                if (refresh) {
                    getCookie('token');
                }
            }
        },
        error: function (error, t, u) {
            alert("error refresh : "+error);
        }
    });
}
function getCookie(name) {
    const cookies = document.cookie.split(';');
    let tt;
    let ttt;
    let tokenData;
    if (cookies != "") {
        for (let i = 0; i < cookies.length; i++) {
            const allcookie = cookies[i].trim();
            const cookie = allcookie.split('=');
            if (cookie[0] == "token") {

                //tt = cookies[i];
                //ttt = tt.substring(6)
                tokenData = JSON.parse(cookie[1]);
                valAccess = tokenData.accessToken;
                valRefresh = tokenData.refreshToken;
                valBrand = tokenData.brand;
                valName = tokenData.name;
                valFac = tokenData.fac;
            }
        }
    }
    else {
        tt = null;
        ttt = null;
        tokenData = null;
    }

    return '';
}