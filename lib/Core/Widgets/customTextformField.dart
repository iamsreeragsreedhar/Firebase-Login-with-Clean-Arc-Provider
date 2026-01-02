import 'package:flutter/material.dart';

class CommonTextformfield extends StatefulWidget {
  final IconData? icn;
  final IconData? suffixIcn;
  final TextEditingController cntrlr;
  final String label;
  final String? Function(String?)? validator;
  final TextInputType? keyboradtype;
  int line;
  void Function()? SuffixIcnTapped;
  bool read;

  CommonTextformfield({
    super.key,
    this.icn,
    required this.cntrlr,
    required this.label,
    this.validator,
    this.suffixIcn,
    this.keyboradtype,
    this.line = 1,
    this.SuffixIcnTapped = null,
    this.read = false,
  });

  @override
  State<CommonTextformfield> createState() => _CommonTextformfieldState();
}

class _CommonTextformfieldState extends State<CommonTextformfield> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: widget.read,
      maxLines: widget.line,
      keyboardType: widget.keyboradtype ?? TextInputType.text,
      validator: widget.validator,
      controller: widget.cntrlr,
      decoration: InputDecoration(
        //  contentPadding: const EdgeInsets.symmetric(
        //         horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        prefixIcon: widget.icn != null ? Icon(widget.icn) : null,
        suffixIcon: widget.suffixIcn != null
            ? GestureDetector(
                onTap: widget.SuffixIcnTapped,
                child: Icon(widget.suffixIcn, color: Colors.grey),
              )
            : null,
        labelText: widget.label,
        hintText: widget.label,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
    );
  }
}