import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

class PrintPreview extends StatelessWidget {
  const PrintPreview({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: OrientationBuilder(
        builder: (context, orientation) {
          // Adjust size based on orientation
          final adjustedSize =
          orientation == Orientation.portrait
              ? size
              : Size(
            size.height,
            size.width,
          ); // Swap dimensions for landscape

          return SafeArea(
            child: PdfPreview(
              allowSharing: false,
              allowPrinting: true,
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
              useActions: false,
              build: (format) => _createPdf(format, adjustedSize),
            ),
          );
        },
      ),
    );
  }


  Future<Uint8List> _createPdf(PdfPageFormat format, Size size) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_4, compress: true);

    // 🔹 Load logo from assets
    final logoBytes = await rootBundle.load('assets/images/logo.png');
    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat(
          size.width,
          size.height,
          marginAll: 10,
        ),
        // 🔹 Header shown at top of each page
        header: (context) => pw.Column(
          children: [
            pw.Container(
              alignment: pw.Alignment.center,
              margin: const pw.EdgeInsets.only(bottom: 10),
              child: pw.Image(
                logoImage,
                width: size.width * 0.25,
              ),
            ),
            pw.Text(
              "* SALES ADVICE *",
              style: pw.TextStyle(
                fontSize: 24,
                fontWeight: pw.FontWeight.normal,
                color: PdfColors.black,
              ),
            ),
            pw.Container(
              width: double.infinity,
              height: 0.5,
              margin: const pw.EdgeInsets.symmetric(vertical: 10),
              color: PdfColors.grey,
            ),
            pw.Text(
              "123456677q3",
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 10),
          ],
        ),
        // 🔹 Footer shown at bottom of each page
        footer: (context) => pw.Container(
          alignment: pw.Alignment.center,
          margin: const pw.EdgeInsets.only(top: 10),
          child: pw.Text(
            "Abir Chanda",
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ),
        // 🔹 Body content (will auto-break to new page if needed)
        build: (context) {
          return [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: List.generate(
                1, // 👉 suppose you have a large list
                    (index) => pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 5),
                  child: pw.Text("Index --> ${index+1}"),
                ),
              ),
            ),
          ];
        },
      ),
    );

    return pdf.save();
  }


/*Future<Uint8List> _createPdf(PdfPageFormat format, Size size) async {
    final pdf = pw.Document(version: PdfVersion.pdf_1_4, compress: true);

    // 🔹 Load logo from assets
    final logoBytes = await rootBundle.load('assets/images/logo.png');
    final logoImage = pw.MemoryImage(logoBytes.buffer.asUint8List());

    for (int i = 0; i < 3; i++) {
      pdf.addPage(
        pw.Page(
          // pageFormat: PdfPageFormat.a4,
          // orientation: pw.PageOrientation.portrait,
          pageFormat: PdfPageFormat(
            size.width,
            size.height,
            //(80 * (72.0 / 25.4)) // * 0.98
            marginAll: 5,
          ), // * (72.0 / 25.4)
          *//*pageFormat: PdfPageFormat.roll80.copyWith(
          marginBottom: 10,
          marginTop: 10,
          marginLeft: 5,
          marginRight: 5,
        ),*//*
          //pageFormat: format,
          build: (context) {
            return pw.SizedBox(
              width: size.width, //double.infinity,
              height: size.height,
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                children: [
                  // 🔹 Logo at top
                  pw.Container(
                    alignment: pw.Alignment.center,
                    margin: const pw.EdgeInsets.only(bottom: 10),
                    child: pw.Image(
                      logoImage,
                      width: size.width * 0.25, // adjust size
                    ),
                  ),
                  pw.Text(
                    "* SALES ADVICE *",
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.normal,
                      color: PdfColors.black,
                    ),
                  ),
                  pw.Container(
                    width: size.width,
                    height: 0.5,
                    margin: pw.EdgeInsets.symmetric(
                      vertical:
                      size.height *
                          0.02,
                    ),
                    color: PdfColors.grey,
                  ),
                  pw.Text(
                    // "${widget.estimationResponseModel.data!.estimationEntry?.estimateNo}",
                    "123456677q3",
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Container(
                    width: size.width,
                    margin: pw.EdgeInsets.only(
                      top:
                      size.height *
                          0.02,
                      bottom:
                      size.height *
                          0.01,
                    ),
                    child: pw.Column(
                      children: List.generate(
                        10,
                            (index) {
                          return pw.Container(
                            width: size.width,
                            margin: const pw.EdgeInsets.symmetric(vertical: 5),
                            child: pw.Container(
                              child: pw.Text("Index-->$index")
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  // pw.Spacer(),
                  pw.Text(
                    // "${widget.estimationResponseModel.data!.estimationEntry?.emplName}",
                    "Abir Chanda",
                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    }

    return pdf.save();
  }*/
}
