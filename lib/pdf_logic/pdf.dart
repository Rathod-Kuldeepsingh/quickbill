// // solve the total amount auto calculate

// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:flutter/widgets.dart';
// import 'package:open_file/open_file.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:pdf/pdf.dart';
// import 'package:path_provider/path_provider.dart';

// Future<void> generateInvoicePDF(
//     String invoiceNumber,
//     String startDate,
//     String closingDate,
//     String startTime,
//     String closeTime,
//     String vehicleNumber,
//     String vehicleType,
//     String receiverName,
//     String guestName,
//     String receiverAddress,
//     String description,
//     String typeDuty,
//     String perKmRs,
//     String perHourRs,
//     String totalAmount,
//     String totalKms,
//     String da,
//     String extraKm,
//     String extraHours,
//     String extraKmRs,
//     String extraHoursRs,
//     String tollTax,
//     Uint8List? signatureImage,
//     String KmsRs
//     ) async {
//   // Validate critical inputs
//   if (invoiceNumber.isEmpty || receiverName.isEmpty) {
//     throw Exception("Invoice Number and Receiver Name are required");
//   }

//   // Check if running on web
//   if (kIsWeb) {
//     throw Exception("PDF generation is not supported on web");
//   }

//   final pdf = pw.Document();

//   // Load custom font
//   final fontData = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
//   final ttf = pw.Font.ttf(fontData);
//   final textStyle = pw.TextStyle(font: ttf, fontSize: 10, color: PdfColors.black);
//   final boldTextStyle = pw.TextStyle(
//       font: ttf, fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.black);
//   final headerStyle = pw.TextStyle(
//       font: ttf, fontSize: 14, fontWeight: pw.FontWeight.bold, color: PdfColors.blue800);
//   final titleStyle = pw.TextStyle(
//       font: ttf, fontSize: 20, fontWeight: pw.FontWeight.bold, color: PdfColors.blue900);

//   double kilometersrs() {
//     double extraKmValue1 = double.tryParse(extraKm) ?? 0;
//     double perKmRupees = double.tryParse(perKmRs) ?? 0;
//     return perKmRupees * extraKmValue1;
//   }

//   double perHourPrice() {
//     double extraHoursValue1 = double.tryParse(extraHours) ?? 0;
//     double perHourRupees = double.tryParse(perHourRs) ?? 0;
//     return perHourRupees * extraHoursValue1;
//   }

//   final totalAmtOfExtraKms = kilometersrs();
//   final totalAmtOfExtraHours = perHourPrice();

//   double calculateTotalExtraCharges() {
//     return totalAmtOfExtraKms + totalAmtOfExtraHours;
//   }

//   double calculateTotalAmount() {
//     double finalAmount = double.tryParse(totalAmount) ?? 0;
//     return calculateTotalExtraCharges() + finalAmount ;
//   }

//   final principalAmount = calculateTotalAmount();
//   final totalExtraCharges = calculateTotalExtraCharges();

//   String formatText(String text, {int wordsPerLine = 4}) {
//     List<String> words = text.split(' ');
//     List<String> lines = [];
//     for (int i = 0; i < words.length; i += wordsPerLine) {
//       lines.add(words
//           .sublist(i,
//               i + wordsPerLine > words.length ? words.length : i + wordsPerLine)
//           .join(' '));
//     }
//     return lines.join('\n');
//   }

//   pdf.addPage(
//     pw.Page(
//       pageFormat: PdfPageFormat.a4,
//       build: (pw.Context context) => pw.Column(
//         crossAxisAlignment: pw.CrossAxisAlignment.start,
//         children: [
//           // Header with Logo Placeholder
//           pw.Container(
//             padding: pw.EdgeInsets.all(10),
//             decoration: pw.BoxDecoration(
//               color: PdfColors.blue50,
//               border: pw.Border(bottom: pw.BorderSide(color: PdfColors.blue900, width: 2)),
//             ),
//             child: pw.Row(
//               mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//               children: [

//                 pw.Text("INVOICE", style: titleStyle),
//               ],
//             ),
//           ),
//           pw.SizedBox(height: 20),

//           // Company and Invoice Details
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Column(
//                 crossAxisAlignment: pw.CrossAxisAlignment.start,
//                 children: [
//                   pw.Text("BHAVARSINGH M.RAJPUT", style: headerStyle),
//                   pw.SizedBox(height: 8),
//                   pw.Text(
//                       "A-205 Savvy Studioz,\nNr. Godrej Garden City,\nGota, Ahmedabad,\nGujarat 382481",
//                       style: textStyle),
//                   pw.Text("Contact: 9924146715 / 9998476025", style: textStyle),
//                   pw.Text("E-mail: rathodyashpal@hotmail.com", style: textStyle),
//                   pw.SizedBox(height: 6),
//                   pw.Text("PAN No: ARHPR5650B", style: boldTextStyle),
//                 ],
//               ),
//               pw.Column(
//                 crossAxisAlignment: pw.CrossAxisAlignment.start,
//                 children: [
//                   pw.Text("INVOICE NO: $invoiceNumber", style: boldTextStyle),
//                   pw.SizedBox(height: 6),
//                   pw.Text("Starting Date: $startDate", style: textStyle),
//                   pw.Text("Closing Date: $closingDate", style: textStyle),
//                   pw.Text("Starting Time: $startTime", style: textStyle),
//                   pw.Text("Closing Time: $closeTime", style: textStyle),
//                   pw.Text("Type Duty: ${typeDuty.toUpperCase()}", style: textStyle),
//                   pw.Text("Vehicle No: ${vehicleNumber.toUpperCase()}", style: textStyle),
//                   pw.Text("Vehicle Type: ${vehicleType.toUpperCase()}", style: textStyle),
//                 ],
//               ),
//             ],
//           ),
//           pw.SizedBox(height: 20),

//           // Receiver Info
//           pw.Text("TO:", style: headerStyle),
//           pw.SizedBox(height: 8),
//           pw.Text(receiverName.toUpperCase(), style: boldTextStyle),
//           pw.Text("Guest Name: $guestName".toUpperCase(),
//               style: boldTextStyle.copyWith(color: PdfColors.black,)),
//           pw.Text(formatText("Address:$receiverAddress").toUpperCase(), style: textStyle),
//           pw.SizedBox(height: 20),

//           // Invoice Details Table
//           pw.Text("INVOICE DETAILS", style: headerStyle.copyWith(fontSize: 14)),
//           pw.SizedBox(height: 10),
//           pw.Table(
//             border: pw.TableBorder.all(color: PdfColors.grey400, width: 1),
//             defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
//             columnWidths: {
//               0: pw.FlexColumnWidth(2), // Description
//               1: pw.FlexColumnWidth(1.4), // Total KMs
//               2: pw.FlexColumnWidth(1.4),//Kms rs
//               3: pw.FlexColumnWidth(1.4), // DA
//               4: pw.FlexColumnWidth(1.4), // Extra KM
//               5: pw.FlexColumnWidth(1.4), // Extra Hours
//               6: pw.FlexColumnWidth(1.4), // Per Extra KM Rs
//               7: pw.FlexColumnWidth(1.4), // Per Hour Rs
//               8: pw.FlexColumnWidth(1.4), // Toll & Tax
//               9: pw.FlexColumnWidth(2), // Total Amount
//             },
//             children: [
//               // Header Row
//               pw.TableRow(
//                 decoration: pw.BoxDecoration(color: PdfColors.blue100),
//                 children: [
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("DESCRIPTION",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("TOTAL KMs",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("KMs Rs",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("DA",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),

//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("TOLL & TAX",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("EXTRA KM",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("EXTRA HOURS",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("EXTRA KM Rs",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("EXTRA HOUR Rs",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("TOTAL AMOUNT",
//                           style: boldTextStyle.copyWith(fontSize: 9, color: PdfColors.blue900))),
//                 ],
//               ),
//               // Data Row
//               pw.TableRow(
//                 decoration: pw.BoxDecoration(color: PdfColors.white),
//                 children: [
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(
//                           child: pw.Text(description.toUpperCase(),
//                               style: textStyle.copyWith(fontSize: 9)))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(totalKms, style: textStyle))),
//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(KmsRs, style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(da, style: textStyle))),
//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(tollTax, style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(extraKm, style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(extraHours, style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(perKmRs, style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(perHourRs, style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text(totalAmount, style: textStyle))),
//                 ],
//               ),
//               // Extra Charges Row
//               pw.TableRow(
//                 decoration: pw.BoxDecoration(color: PdfColors.grey100),
//                 children: [
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("Extra Charges",
//                           style: boldTextStyle.copyWith(fontSize: 9))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(
//                           child: pw.Text(totalAmtOfExtraKms.toStringAsFixed(2),
//                               style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(
//                           child: pw.Text(totalAmtOfExtraHours.toStringAsFixed(2),
//                               style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),

//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(
//                           child: pw.Text(totalExtraCharges.toStringAsFixed(2),
//                               style: textStyle))),
//                 ],
//               ),
//               // Total Row
//               pw.TableRow(
//                 decoration: pw.BoxDecoration(color: PdfColors.blue50),
//                 children: [
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Text("TOTAL",
//                           style: boldTextStyle.copyWith(fontSize: 9))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                    pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(child: pw.Text('-', style: textStyle))),
//                   pw.Padding(
//                       padding: pw.EdgeInsets.all(8),
//                       child: pw.Center(
//                           child: pw.Text(principalAmount.toStringAsFixed(2),
//                               style: boldTextStyle))),
//                 ],
//               ),
//             ],
//           ),
//           pw.SizedBox(height: 20),
//           pw.Text("TOTAL DUE: ${principalAmount.toStringAsFixed(2)} Rs",
//               style: boldTextStyle.copyWith(fontSize: 14, color: PdfColors.blue900)),
//           pw.SizedBox(height: 20),

//           // Signature Section
//           if (signatureImage != null)
//             pw.Row(
//               mainAxisAlignment: pw.MainAxisAlignment.start,
//               children: [
//                 pw.Text("Authorized Signature:", style: boldTextStyle),
//                 pw.SizedBox(width: 10),
//                 pw.Image(pw.MemoryImage(signatureImage), width: 120, height: 60),
//               ],
//             ),
//           pw.SizedBox(height: 10),
//           pw.Text("For, BHAVARSINGH M.RAJPUT", style: boldTextStyle),

//           // Footer
//           pw.SizedBox(height: 20),
//           pw.Container(
//             padding: pw.EdgeInsets.all(10),
//             decoration: pw.BoxDecoration(
//               color: PdfColors.blue50,
//               border: pw.Border(top: pw.BorderSide(color: PdfColors.blue900, width: 2)),
//             ),
//             child: pw.Column(
//               crossAxisAlignment: pw.CrossAxisAlignment.start,
//               children: [
//                 pw.Text("Terms & Conditions:", style: boldTextStyle.copyWith(fontSize: 9)),
//                 pw.Text(
//                     "Payment due within 30 days. Late payments may incur additional charges.",
//                     style: textStyle.copyWith(fontSize: 8)),
//                 pw.SizedBox(height: 5),
//                 pw.Text(
//                     "BHAVARSINGH M.RAJPUT, A-205 Savvy Studioz, Gota, Ahmedabad, Gujarat 382481",
//                     style: textStyle.copyWith(fontSize: 8)),
//                 pw.Text("Contact: 9924146715 / 9998476025 | E-mail: rathodyashpal@hotmail.com",
//                     style: textStyle.copyWith(fontSize: 8)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );

//   try {
//     final bytes = await pdf.save();
//     final fileName = "${receiverName.replaceAll(RegExp(r'[^\w\-]'), '_')}-$invoiceNumber.pdf";
//     final output = await getTemporaryDirectory();
//     final file = File("${output.path}/$fileName");
//     await file.writeAsBytes(bytes);
//     final result = await OpenFile.open(file.path);
//     if (result.type != ResultType.done) {
//     } else {
//     }
//   } catch (e) {
//     rethrow;
//   }
// }
// solve the total amount auto calculate

// ignore_for_file: non_constant_identifier_names

import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:path_provider/path_provider.dart';

Future<void> generateInvoicePDF(
  String invoiceNumber,
  String startDate,
  String closingDate,
  String startTime,
  String closeTime,
  String vehicleNumber,
  String vehicleType,
  String receiverName,
  String guestName,
  String receiverAddress,
  String description,
  String typeDuty,
  String perKmRs,
  String perHourRs,
  String totalAmount,
  String totalKms,
  String da,
  String extraKm,
  String extraHours,
  String extraKmRs,
  String extraHoursRs,
  String tollTax,
  Uint8List? signatureImage,
  String KmsRs,
  String local_charges,
) async {
  // Validate critical inputs
  if (invoiceNumber.isEmpty || receiverName.isEmpty) {
    throw Exception("Invoice Number and Receiver Name are required");
  }

  // Check if running on web
  if (kIsWeb) {
    throw Exception("PDF generation is not supported on web");
  }

  final pdf = pw.Document();

  // Load custom font
  final fontData = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
  final ttf = pw.Font.ttf(fontData);
  final textStyle = pw.TextStyle(
    font: ttf,
    fontSize: 10,
    color: PdfColors.black,
  );
  final boldTextStyle = pw.TextStyle(
    font: ttf,
    fontSize: 10,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.black,
  );
  final headerStyle = pw.TextStyle(
    font: ttf,
    fontSize: 14,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.blue800,
  );
  final titleStyle = pw.TextStyle(
    font: ttf,
    fontSize: 20,
    fontWeight: pw.FontWeight.bold,
    color: PdfColors.blue900,
  );

  double kilometersrs() {
    // count the extrakm price
    double extraKmValue1 = double.tryParse(extraKm) ?? 0;
    double perKmRupees = double.tryParse(perKmRs) ?? 0;
    return perKmRupees * extraKmValue1;
  }

  double perHourPrice() {
    // count the extrahours price
    double extraHoursValue1 = double.tryParse(extraHours) ?? 0;
    double perHourRupees = double.tryParse(perHourRs) ?? 0;
    return perHourRupees * extraHoursValue1;
  }

  // create another varible
  final totalAmtOfExtraKms = kilometersrs();
  final totalAmtOfExtraHours = perHourPrice();

  // for calculate total extra charges
  double calculateTotalExtraCharges() {
    return totalAmtOfExtraKms + totalAmtOfExtraHours;
  }

  // calculate amount with extra charges and final amount
  double calculateTotalAmount() {
    double finalAmount = double.tryParse(totalAmount) ?? 0;
    return calculateTotalExtraCharges() + finalAmount;
  }

  // another varible create
  final principalAmount = calculateTotalAmount();
  final principal = double.tryParse(totalAmount) ?? 0;
  final totalExtraCharges = calculateTotalExtraCharges();

  // for if user select type of duty then show the different total due

  double principalAmount1 = 0.0;
  if (typeDuty.toLowerCase() == 'local') {
    // For local: sum of DA, toll, extra KM, and extra hours
    principalAmount1 = principalAmount;
  } else {
    // For full day/intercity: sum of KM-based amount, DA, toll, extra KM, and extra hours
    principalAmount1 = principal;
  }

  // Parse all values
  double daAmount = double.tryParse(da) ?? 0.0;
  double tollAmount = double.tryParse(tollTax) ?? 0.0;
  double extraKmAmount = double.tryParse(extraKmRs) ?? 0.0;
  double extraHoursAmount = double.tryParse(extraHoursRs) ?? 0.0;
  double totalKmsValue = double.tryParse(totalKms) ?? 0.0;
  double kmsRsValue = double.tryParse(KmsRs) ?? 0.0;
  double totalAmountValue = double.tryParse(totalAmount) ?? 0.0;

  // Calculate base amount based on duty type
  double baseAmount = 0.0;
  if (typeDuty.toLowerCase() == 'local') {
    // For local: base amount is sum of local charges
    baseAmount = daAmount + tollAmount + extraKmAmount + extraHoursAmount;
  } else {
    // For full day/intercity: base amount includes km calculation
    baseAmount =
        (totalKmsValue * kmsRsValue) +
        daAmount +
        tollAmount +
        extraKmAmount +
        extraHoursAmount;
  }

  // The totalAmount from form should match our calculation
  final finalAmount = totalAmountValue; // Use the calculated amount from form

  // Calculate individual components for display
  double kmBasedAmount = totalKmsValue * kmsRsValue;

  String formatText(String text, {int wordsPerLine = 4}) {
    List<String> words = text.split(' ');
    List<String> lines = [];
    for (int i = 0; i < words.length; i += wordsPerLine) {
      lines.add(
        words
            .sublist(
              i,
              i + wordsPerLine > words.length ? words.length : i + wordsPerLine,
            )
            .join(' '),
      );
    }
    return lines.join('\n');
  }

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (pw.Context context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          // Header with Logo Placeholder
          pw.Container(
            padding: pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColors.blue50,
              border: pw.Border(
                bottom: pw.BorderSide(color: PdfColors.blue900, width: 2),
              ),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [pw.Text("INVOICE", style: titleStyle)],
            ),
          ),
          pw.SizedBox(height: 20),

          // Company and Invoice Details
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("BHAVARSINGH M.RAJPUT", style: headerStyle),
                  pw.SizedBox(height: 8),
                  pw.Text(
                    "A-205 Savvy Studioz,\nNr. Godrej Garden City,\nGota, Ahmedabad,\nGujarat 382481",
                    style: textStyle,
                  ),
                  pw.Text("Contact: 9924146715 / 9998476025", style: textStyle),
                  pw.Text(
                    "E-mail: rathodyashpal@hotmail.com",
                    style: textStyle,
                  ),
                  pw.SizedBox(height: 6),
                  pw.Text("PAN No: ARHPR5650B", style: boldTextStyle),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("INVOICE NO: $invoiceNumber", style: boldTextStyle),
                  pw.SizedBox(height: 6),
                  pw.Text("Starting Date: $startDate", style: textStyle),
                  pw.Text("Closing Date: $closingDate", style: textStyle),
                  pw.Text("Starting Time: $startTime", style: textStyle),
                  pw.Text("Closing Time: $closeTime", style: textStyle),
                  pw.Text(
                    "Type Duty: ${typeDuty.toUpperCase()}",
                    style: textStyle,
                  ),
                  pw.Text(
                    "Vehicle No: ${vehicleNumber.toUpperCase()}",
                    style: textStyle,
                  ),
                  pw.Text(
                    "Vehicle Type: ${vehicleType.toUpperCase()}",
                    style: textStyle,
                  ),
                ],
              ),
            ],
          ),
          pw.SizedBox(height: 20),

          // Receiver Info
          pw.Text("TO:", style: headerStyle),
          pw.SizedBox(height: 8),
          pw.Text(receiverName.toUpperCase(), style: boldTextStyle),
          pw.Text(
            "Guest Name: $guestName".toUpperCase(),
            style: boldTextStyle.copyWith(color: PdfColors.black),
          ),
          pw.Text(
            formatText("Address: $receiverAddress").toUpperCase(),
            style: textStyle,
          ),
          pw.SizedBox(height: 20),

          // Invoice Details Table
          pw.Text("INVOICE DETAILS", style: headerStyle.copyWith(fontSize: 14)),
          pw.SizedBox(height: 10),

          // Conditional table based on duty type
          if (typeDuty.toLowerCase() == 'local')
            _buildLocalTable(
              description,
              da,
              tollTax,
              extraKm,
              extraHours,
              perKmRs,
              perHourRs,
              finalAmount,
              textStyle,
              boldTextStyle,
              totalAmtOfExtraKms,
              totalAmtOfExtraHours,
              totalExtraCharges,
              principalAmount,
              local_charges,
              totalKms
            )
          else
            _buildFullDayIntercityTable(
              description,
              totalKms,
              KmsRs,
              da,
              tollTax,
              finalAmount,
              kmBasedAmount,
              textStyle,
              boldTextStyle,
            ),

          pw.SizedBox(height: 20),
          pw.Text(
            "TOTAL DUE: $principalAmount1 Rs",
            style: boldTextStyle.copyWith(
              fontSize: 14,
              color: PdfColors.blue900,
            ),
          ),
          pw.SizedBox(height: 20),

          // Signature Section
          if (signatureImage != null)
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.start,
              children: [
                pw.Text("Authorized Signature:", style: boldTextStyle),
                pw.SizedBox(width: 10),
                pw.Image(
                  pw.MemoryImage(signatureImage),
                  width: 120,
                  height: 60,
                ),
              ],
            ),
          pw.SizedBox(height: 10),
          pw.Text("For, BHAVARSINGH M.RAJPUT", style: boldTextStyle),

          // Footer
          pw.SizedBox(height: 20),
          pw.Container(
            padding: pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              color: PdfColors.blue50,
              border: pw.Border(
                top: pw.BorderSide(color: PdfColors.blue900, width: 2),
              ),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  "Terms & Conditions:",
                  style: boldTextStyle.copyWith(fontSize: 9),
                ),
                pw.Text(
                  "Payment due within 30 days. Late payments may incur additional charges.",
                  style: textStyle.copyWith(fontSize: 8),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  "BHAVARSINGH M.RAJPUT, A-205 Savvy Studioz, Gota, Ahmedabad, Gujarat 382481",
                  style: textStyle.copyWith(fontSize: 8),
                ),
                pw.Text(
                  "Contact: 9924146715 / 9998476025 | E-mail: rathodyashpal@hotmail.com",
                  style: textStyle.copyWith(fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

 final output = await getTemporaryDirectory();
final file = File("${output.path}/invoice.pdf");
await file.writeAsBytes(await pdf.save());
await OpenFile.open(file.path);

}

// Table for Local duty type
pw.Widget _buildLocalTable(
  String description,
  String da,
  String tollTax,
  String extraKm,
  String extraHours,
  String extraKmRs,
  String extraHoursRs,
  double totalAmount,
  pw.TextStyle textStyle,
  pw.TextStyle boldTextStyle,
  dynamic totalAmtOfExtraKms,
  dynamic totalAmtOfExtraHours,
  dynamic totalExtraCharges,
  dynamic principalAmount,
  String local_charge,
  String totalKms,
) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey400, width: 1),
    defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
    columnWidths: {
      0: pw.FlexColumnWidth(3), // Description
      1: pw.FlexColumnWidth(1.8), // local charges
      2: pw.FlexColumnWidth(1.8), // totalkms
      3: pw.FlexColumnWidth(1.4), // DA
      4: pw.FlexColumnWidth(1.6), // Toll & Tax
      5: pw.FlexColumnWidth(2), // Extra KM Rs
      6: pw.FlexColumnWidth(2), // Extra Hours Rs
      7: pw.FlexColumnWidth(1.8), // Extra KM Rs
      8: pw.FlexColumnWidth(1.8), // Extra Hours Rs
      9: pw.FlexColumnWidth(2.4), // Total Amount
    },
    children: [
      // Header Row
      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.blue100),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "DESCRIPTION",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "Local Charge",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "TOTAL KMs",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "DA",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "TOLL & TAX",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "EXTRA KM",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "EXTRA HOURS",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "EXTRA KM Rs",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "EXTRA HOUR Rs",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "TOTAL AMOUNT",
              style: boldTextStyle.copyWith(
                fontSize: 9,
                color: PdfColors.blue900,
              ),
            ),
          ),
        ],
      ),
      // Data Row
      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.white),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                description.toUpperCase(),
                style: textStyle.copyWith(fontSize: 9),
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(local_charge, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(totalKms, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(da, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(tollTax, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(extraKm, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(extraHours, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(extraKmRs, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text(extraHoursRs, style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                totalAmount.toStringAsFixed(2),
                style: boldTextStyle,
              ),
            ),
          ),
        ],
      ),
      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.grey100),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Text(
              "Extra Charges",
              style: boldTextStyle.copyWith(fontSize: 9),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),
           pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                totalAmtOfExtraKms.toStringAsFixed(2),
                style: textStyle,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                totalAmtOfExtraHours.toStringAsFixed(2),
                style: textStyle,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),

          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                totalExtraCharges.toStringAsFixed(2),
                style: textStyle,
              ),
            ),
          ),
        ],
      ),

      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.white),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                'TOTAl AMOUNT'.toUpperCase(),
                style: textStyle.copyWith(fontSize: 9),
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
           pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text('-', style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                principalAmount.toStringAsFixed(2),
                style: boldTextStyle,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

// Table for Full Day and Intercity duty types
pw.Widget _buildFullDayIntercityTable(
  String description,
  String totalKms,
  String KmsRs,
  String da,
  String tollTax,
  double totalAmount,
  double kmBasedAmount,
  pw.TextStyle textStyle,
  pw.TextStyle boldTextStyle,
) {
  return pw.Table(
    border: pw.TableBorder.all(color: PdfColors.grey400, width: 1),
    defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
    columnWidths: {
      0: pw.FlexColumnWidth(2), // Description
      1: pw.FlexColumnWidth(1.2), // Total KMs
      2: pw.FlexColumnWidth(1.2), // KMs Rs
      3: pw.FlexColumnWidth(1.2), // DA
      4: pw.FlexColumnWidth(1.2), // Toll & Tax
      5: pw.FlexColumnWidth(1.5), // Total Amount
    },
    children: [
      // Header Row
      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.blue100),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Text(
              "DESCRIPTION",
              style: boldTextStyle.copyWith(
                fontSize: 8,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Text(
              "TOTAL KMs",
              style: boldTextStyle.copyWith(
                fontSize: 8,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Text(
              "Per KMs Rs",
              style: boldTextStyle.copyWith(
                fontSize: 8,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Text(
              "DA",
              style: boldTextStyle.copyWith(
                fontSize: 8,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Text(
              "TOLL & TAX",
              style: boldTextStyle.copyWith(
                fontSize: 8,
                color: PdfColors.blue900,
              ),
            ),
          ),

          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Text(
              "TOTAL",
              style: boldTextStyle.copyWith(
                fontSize: 8,
                color: PdfColors.blue900,
              ),
            ),
          ),
        ],
      ),
      // Data Row
      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.white),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Center(
              child: pw.Text(
                description.toUpperCase(),
                style: textStyle.copyWith(fontSize: 8),
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Center(
              child: pw.Text(totalKms, style: textStyle.copyWith(fontSize: 8)),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Center(
              child: pw.Text(KmsRs, style: textStyle.copyWith(fontSize: 8)),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Center(
              child: pw.Text(da, style: textStyle.copyWith(fontSize: 8)),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Center(
              child: pw.Text(tollTax, style: textStyle.copyWith(fontSize: 8)),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(6),
            child: pw.Center(
              child: pw.Text(
                totalAmount.toStringAsFixed(2),
                style: boldTextStyle.copyWith(fontSize: 8),
              ),
            ),
          ),
        ],
      ),
      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.white),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                ' '.toUpperCase(),
                style: textStyle.copyWith(fontSize: 9),
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: boldTextStyle)),
          ),
        ],
      ),

      pw.TableRow(
        decoration: pw.BoxDecoration(color: PdfColors.white),
        children: [
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                'TOTAl AMOUNT'.toUpperCase(),
                style: textStyle.copyWith(fontSize: 9),
              ),
            ),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(child: pw.Text("-", style: textStyle)),
          ),
          pw.Padding(
            padding: pw.EdgeInsets.all(8),
            child: pw.Center(
              child: pw.Text(
                totalAmount.toStringAsFixed(2),
                style: boldTextStyle,
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
