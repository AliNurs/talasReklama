import 'package:flutter/material.dart';

class CustomTextfield extends StatefulWidget {
  final String label;
  final String hint;
  final String? helperText;
  final String? errorText;
  final bool isError;

  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final bool isDate;
  final IconData? prefixIcon;

  const CustomTextfield({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.helperText,
    this.errorText,
    this.isError = false,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.isDate = false,
    this.prefixIcon,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.isError ? Colors.red : const Color(0xFFE0E0E0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6A6A6A),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
    
        TextField(
          controller: widget.controller,
          obscureText: _obscureText,
          keyboardType: widget.keyboardType,
          readOnly: widget.isDate,
          onTap: widget.isDate
              ? () async {
                  FocusScope.of(context).unfocus();
    
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1950),
                    lastDate: DateTime(2100),
                  );
    
                  if (pickedDate != null) {
                    widget.controller.text =
                        "${pickedDate.day.toString().padLeft(2, '0')}."
                        "${pickedDate.month.toString().padLeft(2, '0')}."
                        "${pickedDate.year}";
                  }
                }
              : null,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(
              fontSize: 14,
              color: Color(0xFFBDBDBD),
            ),
    
            prefixIcon: widget.prefixIcon != null
                ? Icon(widget.prefixIcon, color: const Color(0xFF9E9E9E))
                : null,
    
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xFF9E9E9E),
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : widget.isDate
                ? const Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: Color(0xFF9E9E9E),
                  )
                : null,
    
            filled: true,
            fillColor: Colors.white,
    
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),
    
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.isError ? Colors.red : Colors.orange,
                width: 1.5,
              ),
            ),
          ),
        ),
    
        if (widget.errorText != null || widget.helperText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(
              widget.errorText ?? widget.helperText ?? '',
              style: TextStyle(
                fontSize: 12,
                color: widget.errorText != null ? Colors.red : Colors.black45,
              ),
            ),
          ),
      ],
    );
  }
}
