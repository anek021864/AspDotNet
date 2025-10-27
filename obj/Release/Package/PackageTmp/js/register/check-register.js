

const { degrees, PDFDocument, rgb, StandardFonts } = PDFLib

var pdfDoc;

var { pdfjsLib } = globalThis;

var xPosition = 0;
var yPosition = 0;
var pageNumber = 1;
var base64Drawing = "";
var base64DesignReview = "";
var base64EstimateCost = "";
var base64InspectionStandard = "";
var base64RequsetSpectSheet = "";
var base64SpectSheet = "";
var approveMode = ""; 

var fileByte;

function ExportPDF() {

    var fileName = "Drawing.pdf"
    // สร้าง Blob object
    const blob = new Blob([fileByte], { type: 'application/pdf' });

    // สร้าง URL ดาวน์โหลด
    const url = URL.createObjectURL(blob);

    // สร้างลิงก์ดาวน์โหลด
    const link = document.createElement('a');
    link.href = url;
    link.download = fileName;

    // คลิกลิงก์เพื่อเริ่มการดาวน์โหลด
    link.click();

    // ลบ URL ดาวน์โหลดเมื่อเสร็จสิ้นการดาวน์โหลด
    URL.revokeObjectURL(url);
}
async function loadPdf(file) {
    //// Fetch an existing PDF document.

    pageNum = 1;
    pageNumber = 1;
    pdfDoc = null;

    var url = ""
    if (file == "drawing") {
        url = "../../content/FileDrawing/" + $("#hdDrawingName").val();
    }
    else if (file == "design-review") {
        url = "../../content/FileDesignReview/" + $("#hdDesignReviewName").val();
    }
    else if (file == "specsheet") {
        url = "../../content/FileDesignSpecSheet/" + $("#hdDesignSpecSheetName").val();
    }
    //caches.open("v1").then((cache) => {
    //    cache.delete(url).then((response) => {
             
    //    });
    //});
    $('#modalPDE-063').loading({
        theme: 'dark',
        message: 'Please wait ...',
        start: true
    });
    var existingPdfBytes = await fetch(url).then(res => res.arrayBuffer());

    // Load a `PDFDocument` from the existing PDF bytes.
    fileByte = existingPdfBytes;
    pdfDoc = await PDFLib.PDFDocument.load(existingPdfBytes);
    await pdfDoc.save();
    document.getElementById('page_count').textContent = pdfDoc.pageCount;
    // Render the initial PDF in the iframe
    saveAndRender(pageNumber);
   // $("#modalRes").modal('toggle');
    $("#modalPDE-063").modal();
    $(':loading').loading('stop');

}

async function addPageToDoc() {
    const pdfDoc_ = pdfDoc.addPage()
    const timesRomanFont = await pdfDoc_.embedFont(StandardFonts.TimesRoman)
    const { width, height } = page.getSize()
    const fontSize = 30
    page.drawText('Adding a page in JavaScript is awesome!', {
        x: 50,
        y: height - 4 * fontSize,
        size: fontSize,
        font: timesRomanFont,
        color: rgb(0, 0.53, 0.71),
    })

    return doc;
}

async function removePageToDoc(doc) {
    const totalPages = doc.getPageCount()
    doc.removePage(totalPages - 1)
    return doc;
}
//var canvas;
var scale = 1.5,
    pageNum = 1,
    pageRendering = false,
    pageNumPending = null,
    canvas = null,
    context = null
;
var offsetImage = 40;

async function saveAndRender(num) {
    // Serialize the `PDFDocument` to bytes (a `Uint8Array`).
    //const pdfBytes = await pdfDoc.save()
    // t = PDFDocument.load(pdfBytes)
    scale = $("#selZoom").val();
    //var pdfDataUri = await pdfDoc.saveAsBase64({ dataUri: true });
    var loadingTask = pdfjsLib.getDocument(fileByte);
    loadingTask.promise.then(function (pdf) {

        pdf.getPage(num).then(function (page) {
            //console.log('Page loaded' + pdf.numPages);
           

            var viewport = page.getViewport({ scale: scale });

            // Prepare canvas using PDF page dimensions
            canvas = document.getElementById('myCanvas');
            context = canvas.getContext('2d');
            context.clearRect(0, 0, canvas.width, canvas.height);
            canvas.height = viewport.height;
            canvas.width = viewport.width;
             
            // Render PDF page into canvas context
            var renderContext = {
                canvasContext: context,
                viewport: viewport
            };
            var renderTask = page.render(renderContext);
            renderTask.promise.then(function () {
                // console.log('Page rendered');
            });

          

        });

        // Update page counters
        document.getElementById('page_num').textContent = num;



    }, function (reason) {
        // PDF loading error
        console.error(reason);
    });
    //  alert(pdfDataUri);
    //  document.getElementById('pdf').src = pdfDataUri;



}

async function addPage() {
    pdfDoc = await addPageToDoc(pdfDoc);
    await saveAndRender(pdfDoc);
}

async function removePage() {
    pdfDoc = await removePageToDoc(pdfDoc);
    await saveAndRender(pdfDoc)
}

async function addStamp() {



    var pages = pdfDoc.getPages();
    var firstPage = pages[pageNum - 1]
    var { width, height } = firstPage.getSize()

    const url = '/content/FilePicture/original-stamp.png';
    var existingPdfBytes = await fetch(url).then(res => res.arrayBuffer())

    var jpgImage = await pdfDoc.embedPng(existingPdfBytes);
    var timesRomanFont = await pdfDoc.embedFont(StandardFonts.TimesRoman)
    var adjustScallX = Math.ceil((canvas.width / scale));
    if (Math.ceil(width) - 50 > adjustScallX) {
        xPosition += 295;
    }
    var adjustScall = Math.ceil((canvas.height / scale));
    yPosition = adjust(adjustScall);

    //if()
    if (offsetImage == 40) {
        xPosition -= 22;
        yPosition -= 17;
        firstPage.drawImage(jpgImage, {

            x: (xPosition),
            y: (757 - yPosition),
            width: offsetImage,
            height: offsetImage,
        });
        var name = sessionStorage.Name;
        var fontSize = 6;
        if (name.length >= 7 && name.length <= 10) {
            fontSize = 5;
        }
        else if (name.length >= 11 && name.length <= 15) {
            fontSize = 3;
        }
        //const font = StandardFonts.Helvetica;
        var imageWidth = xPosition + offsetImage - 1;
        const textWidth = (timesRomanFont.widthOfTextAtSize(name, fontSize)) / 2;
        const centerX = ((imageWidth + xPosition) / 2);
        firstPage.drawText(name, {
            x: (centerX - textWidth),
            y: (764 - yPosition),
            size: fontSize,
            font: timesRomanFont,

            fontWidth: 'bold',
            color: rgb(0, 0, 0.9),
        });
        var now = moment();
        const date = now.format("DD-MMM-YY");
        const fontSizeDate = 7;
        const textWidthDate = (timesRomanFont.widthOfTextAtSize(date, fontSizeDate)) / 2;
        const centerXDate = ((imageWidth + xPosition) / 2);
        firstPage.drawText(date, {

            x: (centerXDate - textWidthDate),
            y: (775 - yPosition),
            size: fontSizeDate,
            font: timesRomanFont,

            fontWidth: 'bold',
            color: rgb(0, 0, 0.9),
        });
    }
    else if (offsetImage == 28) {

        xPosition -= 15;
        yPosition -= 22;
        firstPage.drawImage(jpgImage, {

            x: (xPosition),
            y: (757 - yPosition),
            width: offsetImage,
            height: offsetImage,
        });
        var name = sessionStorage.Name;
        var fontSize = 4;
        if (name.length >= 7 && name.length <= 10) {
            fontSize = 3;
        }
        else if (name.length >= 11 && name.length <= 15) {
            fontSize = 2;
        }
        //const font = StandardFonts.Helvetica;
        var imageWidth = xPosition + offsetImage - 1;
        const textWidth = (timesRomanFont.widthOfTextAtSize(name, fontSize)) / 2;
        const centerX = ((imageWidth + xPosition) / 2);
        firstPage.drawText(name, {
            x: (centerX - textWidth),
            y: (762 - yPosition),
            size: fontSize,
            font: timesRomanFont,

            fontWidth: 'bold',
            color: rgb(0, 0, 0.9),
        });

        var now = moment();
        const date = now.format("DD-MMM-YY");
        const fontSizeDate = 5;
        const textWidthDate = (timesRomanFont.widthOfTextAtSize(date, fontSizeDate)) / 2;
        const centerXDate = ((imageWidth + xPosition) / 2);
        firstPage.drawText(date, {

            x: (centerXDate - textWidthDate),
            y: (769 - yPosition),
            size: fontSizeDate,
            font: timesRomanFont,

            fontWidth: 'bold',
            color: rgb(0, 0, 0.9),
        });
    }
    else {
        xPosition -= 32;
        yPosition -= 7;
        firstPage.drawImage(jpgImage, {

            x: (xPosition),
            y: (757 - yPosition),
            width: offsetImage,
            height: offsetImage,
        });
        var name = sessionStorage.Name;
        var fontSize = 8;
        if (name.length >= 7 && name.length <= 10) {
            fontSize = 7;
        }
        else if (name.length >= 11 && name.length <= 15) {
            fontSize = 5;
        }
        //const font = StandardFonts.Helvetica;
        var imageWidth = xPosition + offsetImage - 1;
        const textWidth = (timesRomanFont.widthOfTextAtSize(name, fontSize)) / 2;
        const centerX = ((imageWidth + xPosition) / 2);
        firstPage.drawText(name, {
            x: (centerX - textWidth),
            y: (768 - yPosition),
            size: fontSize,
            font: timesRomanFont,

            fontWidth: 'bold',
            color: rgb(0, 0, 0.9),
        });
        var now = moment();
        const date = now.format("DD-MMM-YY");
        const fontSizeDate = 9;
        const textWidthDate = (timesRomanFont.widthOfTextAtSize(date, fontSizeDate)) / 2;
        const centerXDate = ((imageWidth + xPosition) / 2);
        firstPage.drawText(date, {

            x: (centerXDate - textWidthDate),
            y: (784 - yPosition),
            size: fontSizeDate,
            font: timesRomanFont,

            fontWidth: 'bold',
            color: rgb(0, 0, 0.9),
        });
    }
    const pdfBytes = await pdfDoc.save();
    fileByte = pdfBytes;
    const blob = new Blob([pdfBytes], { type: 'application/pdf' });
    const url_ = URL.createObjectURL(blob);
    loadPdfCheck(url_).then((doc) => {
        pdfDoc = doc;
        return saveAndRender(pageNum);
    });

}

async function addCheck() {



    var pages = pdfDoc.getPages();
    var firstPage = pages[pageNum - 1]
    var { width, height } = firstPage.getSize()

    const url = '/content/FilePicture/check.png';
    var existingPdfBytes = await fetch(url).then(res => res.arrayBuffer())

    var jpgImage = await pdfDoc.embedPng(existingPdfBytes);
    var timesRomanFont = await pdfDoc.embedFont(StandardFonts.TimesRoman)


    var adjustScall = (canvas.height / scale);


    if (adjustScall > 792) {
        yPosition -= 50
    }

    if (adjustScall > 1185) {
        yPosition -= 350
    }

    
    xPosition -= 7;
    yPosition -= 32;
    firstPage.drawImage(jpgImage, {

        x: (xPosition),
        y: (757 - yPosition),
        width: 10,
        height: 10,
    });

    
    const pdfBytes = await pdfDoc.save();
    fileByte = pdfBytes;
    const blob = new Blob([pdfBytes], { type: 'application/pdf' });
    const url_ = URL.createObjectURL(blob);
    loadPdfCheck(url_).then((doc) => {
        pdfDoc = doc;
        return saveAndRender(pageNum);
    });

}

async function addComment() {



    var pages = pdfDoc.getPages();
    var firstPage = pages[pageNum - 1]
    var { width, height } = firstPage.getSize()

    // const url = 'content/stamp/Picture1.png';
    // var existingPdfBytes = await fetch(url).then(res => res.arrayBuffer())

    //  var jpgImage = await pdfDoc.embedPng(existingPdfBytes);
    var timesRomanFont = await pdfDoc.embedFont(StandardFonts.TimesRoman)


    console.log("ขนาด PDF : " + (width) + "," + (height));
    // console.log("เมาส์คลิก : " + (xPosition) + "," + (yPosition));
    console.log("ตำแหน่งที่ถูก : " + (width - 95) + "," + (height - 153));
    console.log("ปรับ : " + (xPosition) + "," + (yPosition));


    var adjustScallX = Math.ceil((canvas.width / scale));
    if (Math.ceil(width) - 50 > adjustScallX) {
        xPosition += 295;
    }

    var adjustScall = Math.ceil((canvas.height / scale));
    yPosition = adjust(adjustScall);
    xPosition -= 10;
    yPosition -= 15;
    //firstPage.drawImage(jpgImage, {

    //    x: (xPosition),
    //    y: (755 - yPosition),
    //    width: 40,
    //    height: 40,
    //});

    var name = $("#txtCommentFile").val();

    var fontSize = parseInt($("#selFontSize").val());

    //const font = StandardFonts.Helvetica;
    // var imageWidth = xPosition;
    //const textWidth = (timesRomanFont.widthOfTextAtSize(name, fontSize)) / 2;
    //const centerX = ((imageWidth + xPosition) / 2);


    var imageWidth = xPosition + 5;
    const textWidth = (timesRomanFont.widthOfTextAtSize(name, fontSize)) / 2;
    const centerX = ((imageWidth + xPosition) / 2);


    //timesRomanFont.setStyle('bold');

    firstPage.drawText(name, {

        x: ((centerX - textWidth) + 6),
        y: (776 - yPosition),
        size: fontSize,
        font: timesRomanFont,
        fontWidth: 'bold',
        color: rgb(r / 255, g / 255, b / 255),
    });


    const pdfBytes = await pdfDoc.save();
    fileByte = pdfBytes;
    const blob = new Blob([pdfBytes], { type: 'application/pdf' });
    const url_ = URL.createObjectURL(blob);
    loadPdfCheck(url_).then((doc) => {
        pdfDoc = doc;
        return saveAndRender(pageNum);
    });
    // const url = window.URL.createObjectURL(blob);
    //loadPdf(url).then((doc) => {
    //    pdfDoc = doc;
    //    return saveAndRender(pdfDoc);
    //})

}

async function prepareDocument() {


    $("#modalPDE-063").modal('toggle');
    if ($("#hdType").val() != "ECN") {

       
        $('#modalRes ').loading({
            theme: 'dark',
            message: 'Please wait ...',
            start: true
        });
        if (approveMode == "drawing") {
            base64Drawing = await pdfDoc.saveAsBase64({ dataUri: true });
            $("#lbStatusPDE063").text("[ OK ]");
            $("#lbStatusPDE063").css("color", "#07dc18");
        }
        else if (approveMode == "design-review") {
            base64DesignReview = await pdfDoc.saveAsBase64({ dataUri: true });
            $("#lbStatusPDE065").text("[ OK ]");
            $("#lbStatusPDE065").css("color", "#07dc18");

        }
        else if (approveMode == "specsheet") {
            base64SpectSheet = await pdfDoc.saveAsBase64({ dataUri: true });

            $("#lbStatusPDE037").text("[ OK ]");
            $("#lbStatusPDE037").css("color", "#07dc18");

        }
        $(':loading').loading('stop');
      
    }
    else {
        $('#modalResECN ').loading({
            theme: 'dark',
            message: 'Please wait ...',
            start: true
        });
        if (approveMode == "drawing") {
            base64Drawing = await pdfDoc.saveAsBase64({ dataUri: true });
            $("#lbStatusPDE063ECN").text("[ OK ]");
            $("#lbStatusPDE063ECN").css("color", "#07dc18");
        }
        else if (approveMode == "design-review") {
            base64DesignReview = await pdfDoc.saveAsBase64({ dataUri: true });
            $("#lbStatusPDE065ECN").text("[ OK ]");
            $("#lbStatusPDE065ECN").css("color", "#07dc18");

        }
        else if (approveMode == "specsheet") {
            base64SpectSheet = await pdfDoc.saveAsBase64({ dataUri: true });

            $("#lbStatusPDE037ECN").text("[ OK ]");
            $("#lbStatusPDE037ECN").css("color", "#07dc18");

        }
        $(':loading').loading('stop');
    }
  
}

async function loadPdfCheck(urls) {
    // Fetch an existing PDF document.

    //const url = '../content/manual/OperationManual.pdf';
    const url = urls;
    const existingPdfBytes = await fetch(url).then(res => res.arrayBuffer())

    // Load a `PDFDocument` from the existing PDF bytes.
    return await PDFDocument.load(existingPdfBytes)
}

/**
* If another page rendering in progress, waits until the rendering is
* finised. Otherwise, executes rendering immediately.
*/
function queueRenderPage(num) {
    if (pageRendering) {
        pageNumPending = num;
    } else {
        saveAndRender(num);
    }
}

/**
 * Displays previous page.
 */
function onPrevPage() {
    if (pageNum <= 1) {
        return;
    }
    pageNum--;
    queueRenderPage(pageNum);
}
//

/**
 * Displays next page.
 */
function onNextPage() {
    if (pageNum >= pdfDoc.pageCount) {
        return;
    }
    pageNum++;
    queueRenderPage(pageNum);
}

function OnFirstPage() {
    pageNum = 1;
    queueRenderPage(pageNum);
}

var r = 0, g = 0, b = 0;

function printColor(ev) {
    var color = ev.target.value
    r = parseInt(color.substr(1, 2), 16)
    g = parseInt(color.substr(3, 2), 16)
    b = parseInt(color.substr(5, 2), 16)

}

function imSmall() {

    offsetImage = 28;
    const imageElementSm = document.getElementById("im-sm");
    imageElementSm.style.border = "2px solid red";
    const imageElementMd = document.getElementById("im-md");
    imageElementMd.style.border = "none";
    const imageElementBig = document.getElementById("im-big");
    imageElementBig.style.border = "none";
}
function imMid() {

    offsetImage = 40;
    
    const imageElementSm = document.getElementById("im-sm");
    imageElementSm.style.border = "none";
    const imageElementMd = document.getElementById("im-md");
    imageElementMd.style.border = "2px solid red";
    const imageElementBig = document.getElementById("im-big");
    imageElementBig.style.border = "none";
}
function imBig() {

    offsetImage = 60;
    
    const imageElementSm = document.getElementById("im-sm");
    imageElementSm.style.border = "none";
    const imageElementMd = document.getElementById("im-md");
    imageElementMd.style.border = "none";
    const imageElementBig = document.getElementById("im-big");
    imageElementBig.style.border = "2px solid red";
}

$(document).ready(function () {


    document.getElementById('prev').addEventListener('click', onPrevPage);
    document.getElementById('next').addEventListener('click', onNextPage);
    document.getElementById('save').addEventListener('click', prepareDocument);
    document.getElementById('first').addEventListener('click', OnFirstPage);

    imMid();

    $('body').on('change', '#selZoom', function () {
        saveAndRender(pageNum)
    });


    $('body').on('click', '#btnDrawing', function () {
        approveMode = "drawing";
        loadPdf(approveMode); 
        $("#lbStatusPDE063").text("[ NG ]");
        $("#lbStatusPDE063").css("color", "#8b0707");
    });
    $('body').on('click', '#btnDesignReview', function () {
        approveMode = "design-review";
        loadPdf(approveMode); 
        $("#lbStatusPDE065").text("[ NG ]");
        $("#lbStatusPDE065").css("color", "#8b0707");
    });

    $('body').on('click', '#btnSepcSheet', function () {
        approveMode = "specsheet";
        loadPdf(approveMode);
        $("#lbStatusPDE037").text("[ NG ]");
        $("#lbStatusPDE037").css("color", "#8b0707");
    });


    $('body').on('click', '#btnDrawingECN', function () {
        approveMode = "drawing";
        loadPdf(approveMode);
        $("#lbStatusPDE063ECN").text("[ NG ]");
        $("#lbStatusPDE063ECN").css("color", "#8b0707");
    });
    $('body').on('click', '#btnDesignReviewECN', function () {
        approveMode = "design-review";
        loadPdf(approveMode);
        $("#lbStatusPDE065ECN").text("[ NG ]");
        $("#lbStatusPDE065ECN").css("color", "#8b0707");
    });
     
    $('body').on('click', '#btnSepcSheetECN', function () {
        approveMode = "specsheet";
        loadPdf(approveMode);
        $("#lbStatusPDE037").text("[ NG ]");
        $("#lbStatusPDE037").css("color", "#8b0707");
    });
    

    //$('body').on('click', '#btnDrawing', function () {

    //    loadPdf("Drawing");
    //    approveMode = "drawing";
    //    $("#lbStatusPDE063").text("[ NG ]");
    //    $("#lbStatusPDE063").css("color", "#8b0707");
    //});
    //$('body').on('click', '#btnDrawing', function () {

    //    loadPdf("Drawing");
    //    approveMode = "drawing";
    //    $("#lbStatusPDE063").text("[ NG ]");
    //    $("#lbStatusPDE063").css("color", "#8b0707");
    //});
    //$('body').on('click', '#btnDrawing', function () {

    //    loadPdf("Drawing");
    //    approveMode = "drawing";
    //    $("#lbStatusPDE063").text("[ NG ]");
    //    $("#lbStatusPDE063").css("color", "#8b0707");
    //});






    $('body').on('change', '#filePDE-065', function (event) {

        loadPdf(event);
        approveMode = "design-review";
        $("#lbStatusPDE065").text("[ NG ]");
        $("#lbStatusPDE065").css("color", "#8b0707");
    });
    $('body').on('change', '#filePDE-055', function (event) {

        loadPdf(event);
        approveMode = "estimateCost";
        $("#lbStatusPDE055").text("[ NG ]");
        $("#lbStatusPDE055").css("color", "#8b0707");
    });
    $('body').on('change', '#file-pde-054', function (event) {

        loadPdf(event);
        approveMode = "inspection-standard";
        $("#lbStatusPDE054").text("[ NG ]");
        $("#lbStatusPDE054").css("color", "#8b0707");
    });
    $('body').on('change', '#file-pde-036', function (event) {

        loadPdf(event);
        approveMode = "request-specsheet";
        $("#lbStatusPDE036").text("[ NG ]");
        $("#lbStatusPDE036").css("color", "#8b0707");
    });
    $('body').on('change', '#file-pde-037', function (event) {

        loadPdf(event);
        approveMode = "specsheet";
        $("#lbStatusPDE037").text("[ NG ]");
        $("#lbStatusPDE037").css("color", "#8b0707");
    });



    //loadPdf().then((doc) => {
    //    pdfDoc = doc;
    //    return saveAndRender(pageNum);
    //})


    var canvas = document.getElementById('myCanvas');
    canvas.addEventListener('mousemove', (event) => {
        const rect = canvas.getBoundingClientRect();
        const x = event.clientX - rect.left;
        const y = (event.clientY - rect.top);
        xPosition = ((x));
        yPosition = ((y));

        xPosition = xPosition / scale;
        yPosition = yPosition / scale;

        //if (yPosition >= 750) {
        //    yPosition = 750;
        //}
        //if (yPosition <= 0) {
        //    yPosition = 0;
        //}
        //if (xPosition >= 570) {
        //    xPosition = 570;
        //}



        // console.log("เมาส์ "+ xPosition + "," + yPosition);
        //console.log("pdf "+width + "," + height);

    });

    canvas.addEventListener('click', (event) => {


        // console.log("Click" + (parseInt(xPosition) - parseInt(95)) + "," + (parseInt(xPosition) - parseInt(153)));
        if ($("#selMode").val() == "0") {
            addStamp();
        }
        else if ($("#selMode").val() == "1")
        {
            addComment();
        }
        else {
            addCheck();
        }


    });

});