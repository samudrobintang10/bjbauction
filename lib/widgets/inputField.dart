import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:bjbauction/utils/color.dart';
import 'package:intl/intl.dart';
import 'package:image_picker/image_picker.dart';

class InputField extends StatefulWidget {
  final String label;
  final TextInputType keyboardType;
  final IconData icon;
  final bool isDatePicker;
  final bool isDropdown;
  final bool isImagePicker;
  final List<String>? dropdownItems;
  final Function(String)? onChanged;
  final Function(XFile?)? onImagePicked;
  final String? initialValue;
  final int maxLines;

  const InputField({
    Key? key,
    required this.label,
    required this.keyboardType,
    required this.icon,
    this.isDatePicker = false,
    this.isDropdown = false,
    this.isImagePicker = false,
    this.dropdownItems,
    this.onChanged,
    this.onImagePicked,
    this.initialValue,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  _InputFieldState createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  final TextEditingController _controller = TextEditingController();
  String? _selectedDropdownValue;
  Uint8List? _selectedImageBytes;

  @override
  void initState() {
    super.initState();
    if (widget.isDropdown) {
      if (widget.initialValue != null &&
          (widget.dropdownItems?.contains(widget.initialValue) ?? false)) {
        _selectedDropdownValue = widget.initialValue;
      }
    } else if (widget.initialValue != null) {
      _controller.text = widget.initialValue!;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      setState(() {
        _controller.text = formattedDate;
      });
      if (widget.onChanged != null) {
        widget.onChanged!(formattedDate);
      }
    }
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() {
        _selectedImageBytes = bytes;
      });
      if (widget.onImagePicked != null) {
        widget.onImagePicked!(image);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        widget.isDropdown
            ? DropdownButtonFormField<String>(
              value: _selectedDropdownValue,
              items:
                  widget.dropdownItems?.map((String item) {
                    return DropdownMenuItem(value: item, child: Text(item));
                  }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDropdownValue = value;
                });
                if (widget.onChanged != null) {
                  widget.onChanged!(value!);
                }
              },
              decoration: _inputDecoration(),
            )
            : widget.isImagePicker
            ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blueGrey.shade100),
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    child:
                        _selectedImageBytes == null
                            ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image,
                                    color: CustomColors.primary,
                                    size: 50,
                                  ),
                                  Text("Upload Gambar"),
                                ],
                              ),
                            )
                            : ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.memory(
                                _selectedImageBytes!,
                                width: double.infinity,
                                height: 200,
                                fit: BoxFit.cover,
                              ),
                            ),
                  ),
                ),
              ],
            )
            : TextFormField(
              keyboardType: widget.keyboardType,
              controller: _controller,
              maxLines: widget.maxLines,
              readOnly: widget.isDatePicker,
              onTap: widget.isDatePicker ? () => _selectDate(context) : null,
              onChanged: widget.onChanged,
              decoration: _inputDecoration(),
            ),
      ],
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      // Border, warna isian, dan padding mengikuti inputDecorationTheme di main.dart
      prefixIcon: Icon(widget.icon, color: CustomColors.primary),
      hintText: widget.label,
    );
  }
}
