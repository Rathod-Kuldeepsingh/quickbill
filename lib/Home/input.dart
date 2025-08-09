// ignore_for_file: file_names, library_private_types_in_public_api, non_constant_identifier_names

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:quickbill/pdf_logic/pdf.dart';
import 'package:signature/signature.dart';

class InvoiceForm extends StatefulWidget {
  const InvoiceForm({super.key});

  @override
  _InvoiceFormState createState() => _InvoiceFormState();
}

class _InvoiceFormState extends State<InvoiceForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController invoiceNumber = TextEditingController();
  final TextEditingController startDate = TextEditingController();
  final TextEditingController closingDate = TextEditingController();
  final TextEditingController startTime = TextEditingController();
  final TextEditingController closeTime = TextEditingController();
  final TextEditingController vehiclenumber = TextEditingController();
  final TextEditingController vehicletype = TextEditingController();
  final TextEditingController perkmrs = TextEditingController();
  final TextEditingController perhoursrs = TextEditingController();
  final TextEditingController receiverName = TextEditingController();
  final TextEditingController guestname = TextEditingController();
  final TextEditingController receiverAddress = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController typeduty = TextEditingController();
  final TextEditingController totalAmount = TextEditingController();
  final TextEditingController totalKms = TextEditingController();
  final TextEditingController da = TextEditingController();
  final TextEditingController extraKm = TextEditingController();
  final TextEditingController extraHours = TextEditingController();
  final TextEditingController tollTax = TextEditingController();
  final TextEditingController extraHoursRs = TextEditingController();
  final TextEditingController extraKmRs = TextEditingController();
  final TextEditingController KmsRs = TextEditingController();
  final TextEditingController local_charges = TextEditingController();
  final SignatureController _signatureController =
      SignatureController(penStrokeWidth: 3, penColor: Colors.black);
  Uint8List? signatureImage;

  // Dropdown value for duty type
  String? selectedDutyType;
  final List<String> dutyTypes = ['Local', 'Full Day', 'Intercity'];

  Future<void> _saveSignature() async {
    final signature = await _signatureController.toPngBytes();
    if (signature != null) {
      setState(() {
        signatureImage = signature;
      });
    }
  }

  bool _isGenerating = false;

  void _calculateTotalAmount() {
    if (selectedDutyType == 'Local') {
      // For local duty, calculate based on DA, toll tax, extra km, and extra hours
      final kms = double.tryParse(totalKms.text) ?? 0.0;
      final daAmount = double.tryParse(da.text) ?? 0.0;
      final tollAmount = double.tryParse(tollTax.text) ?? 0.0;
      final localCharge = double.tryParse(local_charges.text)?? 0.0;
      final total = daAmount + tollAmount + localCharge ;
      
      setState(() {
        totalAmount.text = total.toStringAsFixed(2);
      });
    } else {
      // For Full Day and Intercity, calculate based on total KMs and rate
      final kms = double.tryParse(totalKms.text) ?? 0.0;
      final rate = double.tryParse(KmsRs.text) ?? 0.0;
      final daAmount = double.tryParse(da.text) ?? 0.0;
      final tollAmount = double.tryParse(tollTax.text) ?? 0.0;
      final total = (kms * rate) + daAmount + tollAmount;

      setState(() {
        totalAmount.text = total.toStringAsFixed(2);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    // Add listeners for calculation - all fields that can affect total
    totalKms.addListener(_calculateTotalAmount);
    KmsRs.addListener(_calculateTotalAmount);
    da.addListener(_calculateTotalAmount);
    tollTax.addListener(_calculateTotalAmount);
    local_charges.addListener(_calculateTotalAmount);
    
  }

  @override
  void dispose() {
    // Remove listeners
    totalKms.removeListener(_calculateTotalAmount);
    KmsRs.removeListener(_calculateTotalAmount);
    da.removeListener(_calculateTotalAmount);
    tollTax.removeListener(_calculateTotalAmount);
    local_charges.removeListener(_calculateTotalAmount);
    
    // Dispose controllers
    totalKms.dispose();
    KmsRs.dispose();
    totalAmount.dispose();
    da.dispose();
    tollTax.dispose();  
    local_charges.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey.shade200,
        title: Text(
          "Generate Invoice",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionCard("Invoice Details", [
                _buildTextField(invoiceNumber, "Invoice Number"),
                Row(
                  children: [
                    Expanded(
                        child: _buildDateField(context, startDate, "Start Date")),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildDateField(context, closingDate, "Closing Date")),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                        child: _buildTimeField(context, startTime, "Starting Time")),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildTimeField(context, closeTime, "Closing Time")),
                  ],
                ),
              ]),
              const SizedBox(height: 16),
              _buildSectionCard("Receiver Information", [
                _buildTextField(receiverName, "Receiver Name"),
                _buildTextField(guestname, "Guest Name"),
                _buildTextField(receiverAddress, "Receiver Address"),
              ]),
              const SizedBox(height: 16),
              _buildSectionCard("Trip Details", [
                _buildTextField(description, "Description"),
                _buildTextField(vehiclenumber, "Vehicle Number"),
                _buildTextField(vehicletype, "Vehicle Type"),
                
                // Type of Duty Dropdown
                _buildDropdownField(),
                
                // Conditional fields based on duty type
                if (selectedDutyType != null) ..._buildConditionalFields(),
                
                // Total Amount (always visible)
                _buildTextField(totalAmount, "Total Amount", 
                    keyboardType: TextInputType.number, readOnly: true),
              ]),
              
              const SizedBox(height: 16),
              _buildSectionCard("Signature", [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Signature(controller: _signatureController),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(
                      label: "Save Signature",
                      icon: Icons.save,
                      color: Colors.black,
                      onPressed: _saveSignature,
                    ),
                    const SizedBox(width: 12),
                    _buildActionButton(
                      label: "Clear",
                      icon: Icons.clear,
                      color: Colors.red.shade600,
                      onPressed: () => _signatureController.clear(),
                    ),
                  ],
                ),
              ]),
              const SizedBox(height: 24),
              Center(
                child:
                //  _isGenerating
                //     ? CircularProgressIndicator(
                //         color: Colors.black,
                //         strokeWidth: 7,
                //       )
                     _buildActionButton(
                        label: "Generate Invoice",
                        icon: Icons.picture_as_pdf,
                        color: Colors.black,
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            // setState(() {
                            //   _isGenerating = true;
                            // });

                            // Set typeduty controller text to selected value
                            typeduty.text = selectedDutyType ?? '';

                            await generateInvoicePDF(
                              invoiceNumber.text,
                              startDate.text,
                              closingDate.text,
                              startTime.text,
                              closeTime.text,
                              vehiclenumber.text,
                              vehicletype.text,
                              receiverName.text,
                              guestname.text,
                              receiverAddress.text,
                              description.text,
                              typeduty.text,
                              perkmrs.text,
                              perhoursrs.text,
                              totalAmount.text,
                              totalKms.text,
                              da.text,
                              extraKm.text,
                              extraHours.text,
                              extraKmRs.text,
                              extraHoursRs.text,
                              tollTax.text,
                              signatureImage,
                              KmsRs.text,
                              local_charges.text
                            );

                            // setState(() {
                            //   _isGenerating = false;
                            // });
                          }
                        },
                        isPrimary: true,
                      ),
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: selectedDutyType,
        dropdownColor: Colors.white,
        borderRadius:BorderRadius.circular(20),
        decoration: InputDecoration(
          labelText: "Type of Duty",
          labelStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        items: dutyTypes.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value, style: TextStyle(fontSize: 14)),
          );
        }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            selectedDutyType = newValue;
            // Clear total amount when duty type changes
            totalAmount.clear();
            // Clear relevant fields when switching types
            if (newValue == 'Local') {
              totalKms.clear();
              KmsRs.clear();
            }
            // Recalculate after duty type change
            _calculateTotalAmount();
          });
        },
        validator: (value) => value == null ? "Please select duty type" : null,
      ),
    );
  }

  List<Widget> _buildConditionalFields() {
    List<Widget> fields = [];

    if (selectedDutyType == 'Local') {
      // Local duty fields: DA, Toll & Tax, Extra KM, Extra Hours, Extra KM Rs, Per Hours Rs
      fields.addAll([
        Row(
          children: [
             Expanded(child: _buildTextField(local_charges, "Local Charges", keyboardType: TextInputType.number)),
             const SizedBox(width: 12),
            Expanded(child: _buildTextField(totalKms, "Total Kms", keyboardType: TextInputType.number)),
          ],
        ),
        Row(
          children: [
            Expanded(child: _buildTextField(da, "DA (Daily Allowance)", keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(tollTax, "Toll & Tax", keyboardType: TextInputType.number)),
          ],
        ),
        Row(
          children: [
            Expanded(child: _buildTextField(extraKm, "Extra KM", keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(extraHours, "Extra Hours", keyboardType: TextInputType.number)),
          ],
        ),
        Row(
          children: [
            Expanded(child: _buildTextField(perkmrs, "Extra KM Rs.", keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(perhoursrs, "Extra Hours Rs.", keyboardType: TextInputType.number)),
          ],
        ),
      ]);
    } else if (selectedDutyType == 'Full Day' || selectedDutyType == 'Intercity') {
      // Full Day and Intercity: All fields
      fields.addAll([
        Row(
          children: [
            Expanded(child: _buildTextField(totalKms, "Total KMs", keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(KmsRs, "KMs Rs.", keyboardType: TextInputType.number)),
          ],
        ),
        Row(
          children: [
            Expanded(child: _buildTextField(da, "DA (Daily Allowance)", keyboardType: TextInputType.number)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(tollTax, "Toll & Tax", keyboardType: TextInputType.number)),
          ],
        ),
       
      ]);
    }

    return fields;
  }

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Card(
      color: Colors.grey.shade100,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text, bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        readOnly: readOnly,
        cursorColor: Colors.black,
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        keyboardType: keyboardType,
        style: TextStyle(fontSize: 14),
        validator: (value) => value!.isEmpty ? "Required" : null,
      ),
    );
  }

  Widget _buildTimeField(BuildContext context, TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: () async {
          FocusScope.of(context).unfocus();
          TimeOfDay? pickedTime = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
            builder: (BuildContext context, Widget? child) {
              return Theme(
                data: ThemeData.light().copyWith(
                  scaffoldBackgroundColor: Colors.white,
                  primaryColor: Colors.black,
                  timePickerTheme: TimePickerThemeData(
                    backgroundColor: Colors.white,
                    dialHandColor: Colors.black,
                    hourMinuteColor: Colors.grey.shade100,
                    hourMinuteTextColor: Colors.black87,
                    dayPeriodColor: Colors.grey.shade50,
                    entryModeIconColor: Colors.black,
                  ),
                  buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
                ),
                child: child!,
              );
            },
          );

          if (pickedTime != null) {
            setState(() {
              controller.text = pickedTime.format(context);
            });
          }
        },
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          suffixIcon: Icon(Icons.access_time_filled, color: Colors.black, size: 20),
        ),
        style: TextStyle(fontSize: 14),
        validator: (value) => value!.isEmpty ? "Please select a time" : null,
      ),
    );
  }

  Widget _buildDateField(BuildContext context, TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: () async {
          FocusScope.of(context).unfocus();
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
            builder: (context, child) {
              return Theme(
                data: ThemeData(
                  primaryColor: Colors.black,
                  hintColor: Colors.black,
                  scaffoldBackgroundColor: Colors.white,
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black,
                    ),
                  ),
                  colorScheme: ColorScheme.light(
                    primary: Colors.black,
                    onPrimary: Colors.white,
                    onSurface: Colors.black87,
                  ),
                  dialogTheme: DialogThemeData(backgroundColor: Colors.white),
                ),
                child: child!,
              );
            },
          );

          if (pickedDate != null) {
            setState(() {
              controller.text = "${pickedDate.day.toString().padLeft(2, '0')}/"
                  "${pickedDate.month.toString().padLeft(2, '0')}/"
                  "${pickedDate.year}";
            });
          }
        },
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.black, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          suffixIcon: Icon(Icons.calendar_month, color: Colors.black, size: 20),
        ),
        style: TextStyle(fontSize: 14),
        validator: (value) => value!.isEmpty ? "Please select a date" : null,
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    bool isPrimary = false,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white, size: 20),
        label: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: isPrimary
              ? const EdgeInsets.symmetric(horizontal: 24, vertical: 14)
              : const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 3,
          shadowColor: color.withOpacity(0.4),
        ),
      ),
    );
  }
}