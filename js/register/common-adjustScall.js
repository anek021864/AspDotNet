function adjust(adjustScall) {
    if (adjustScall <= 510) {
        yPosition -= -283
    }
    else if (adjustScall >= 511 && adjustScall <= 595) {
        yPosition -= -195
    }
    else if (adjustScall >= 596 && adjustScall <= 610) {
        yPosition -= -300
    }
    else if (adjustScall >= 611 && adjustScall <= 791) {
        yPosition -= -180
    }
    else if (adjustScall >= 792 && adjustScall <= 840) {
        yPosition -= 0
    }
    else if (adjustScall >= 841 && adjustScall <= 1137) {
        yPosition -= 50
    }
    else if (adjustScall >= 1138 && adjustScall <= 1185) {
        yPosition -= 345
    }
    else if (adjustScall >= 1186 && adjustScall <= 1502) {
        yPosition -= 400
    }
    else if (adjustScall >= 1503 && adjustScall <= 1683) {
        yPosition -= 712
    }
    else if (adjustScall >= 1684 && adjustScall <= 2550) {
        yPosition -= 890
    }
    else {
        yPosition -= 1760
    }

    return yPosition;
}