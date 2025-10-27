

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
//var canvas;
var scale = 1.5,
    pageNum = 1,
    pageRendering = false,
    pageNumPending = null,
    canvas = null,
    context = null
    ;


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
async function loadPdfShow(urls) {

    
    pageNum = 1;
    pageNumber = 1;
    pdfDoc = null;
    const url = urls;
    const existingPdfBytes = await fetch(url).then(res => res.arrayBuffer())

   // var existingPdfBytes = await fetch(url).then(res => res.arrayBuffer());

    // Load a `PDFDocument` from the existing PDF bytes.
    fileByte = existingPdfBytes;
    pdfDoc = await PDFLib.PDFDocument.load(existingPdfBytes);
    await pdfDoc.save();
    document.getElementById('page_count').textContent = pdfDoc.pageCount;
    // Render the initial PDF in the iframe
    saveAndRender(pageNumber);

  
   // return await PDFDocument.load(existingPdfBytes, pageNumber);

}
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

        $(':loading').loading('stop');

    }, function (reason) {
        // PDF loading error
        console.error(reason);
    });
    //  alert(pdfDataUri);
    //  document.getElementById('pdf').src = pdfDataUri;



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

$(document).ready(function () {
    document.getElementById('prev').addEventListener('click', onPrevPage);
    document.getElementById('next').addEventListener('click', onNextPage);
  
    document.getElementById('first').addEventListener('click', OnFirstPage);
    $('body').on('change', '#selZoom', function () {
        saveAndRender(pageNum)
    });
});