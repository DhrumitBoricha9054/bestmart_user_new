import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:flutter/material.dart';

class InputDecorations {
  static InputDecoration buildInputDecoration_1({hintText = "", fillColor}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      counterText: "",
      fillColor: fillColor ?? Colors.grey.shade50,
      hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyTheme.noColor, width: 0.2),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyTheme.accent_color, width: 0.5),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16.0,
      ),
    );
  }

  static TextStyle textstyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 13,
    );
  }

  // static InputDecoration buildInputDecoration_2(
  //     {hintText = "",
  //     required Function onTap,
  //     IconData? icon,
  //     Color? iconColor}) {
  //   return InputDecoration(
  //       hintText: hintText,
  //       filled: true,
  //       fillColor: Colors.grey.shade50,
  //       hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
  //       enabledBorder: OutlineInputBorder(
  //         borderSide: BorderSide(color: MyTheme.noColor, width: 0.2),
  //         borderRadius: const BorderRadius.all(
  //           const Radius.circular(6.0),
  //         ),
  //       ),
  //       suffixIcon: IconButton(
  //         icon: Icon(
  //           icon,
  //           color: iconColor,
  //         ),
  //         onPressed: onTap(),
  //       ),
  //       focusedBorder: OutlineInputBorder(
  //         borderSide: BorderSide(color: MyTheme.accent_color, width: 0.5),
  //         borderRadius: const BorderRadius.all(
  //           const Radius.circular(6.0),
  //         ),
  //       ),
  //       contentPadding: EdgeInsets.symmetric(horizontal: 16.0));
  // }

  static InputDecoration buildInputDecoration_2({
    hintText = "",
    required Function onTap,
    IconData? icon,
    Color? iconColor,
  }) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: Colors.white,
      hintStyle: TextStyle(fontSize: 16.0, color: MyTheme.medium_grey),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyTheme.white, width: 0.5),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      suffixIcon: IconButton(
        icon: Icon(
          icon,
          color: iconColor,
        ),
        onPressed: () => onTap(), // Pass the function reference correctly
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyTheme.white, width: 0.5),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.0),
    );
  }

  static InputDecoration buildInputDecoration_phone({hintText = ""}) {
    return InputDecoration(
        hintText: hintText,
        counterText: "",
        hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: MyTheme.textfield_grey, width: 0.5),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(6.0),
            bottomRight: Radius.circular(6.0),
          ),
        ),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: MyTheme.accent_color, width: 0.5),
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(6.0),
                bottomRight: Radius.circular(6.0))),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.0));
  }

  static InputDecoration buildInputDecoration_border(
      {hintText = "", fillColor, Color? borderColor}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      counterText: "",
      fillColor: fillColor ?? Colors.grey.shade50,
      hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
      enabledBorder: OutlineInputBorder(
        borderSide:
            BorderSide(color: borderColor ?? MyTheme.accent_color, width: 0.2),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide:
            BorderSide(color: borderColor ?? MyTheme.accent_color, width: 0.5),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16.0,
      ),
    );
  }

  static InputDecoration buildInputDecoration_2border(
      {hintText = "",
      required Function onTap,
      IconData? icon,
      Color? iconColor,
      Color? borderColor}) {
    return InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.grey.shade50,
        hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? MyTheme.accent_color, width: 0.2),
          borderRadius: const BorderRadius.all(
            const Radius.circular(6.0),
          ),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            icon,
            color: iconColor,
            size: 20.0,
          ),
          onPressed: onTap(),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: borderColor ?? MyTheme.accent_color, width: 0.5),
          borderRadius: const BorderRadius.all(
            const Radius.circular(6.0),
          ),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.0));
  }

  static InputDecoration inquiryFormDecoration({hintText = "", fillColor}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: fillColor ?? Colors.grey.shade50,
      hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyTheme.dark_grey, width: 0.5),
        borderRadius: const BorderRadius.all(
          const Radius.circular(6.0),
        ),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MyTheme.accent_color, width: 0.5),
        borderRadius: BorderRadius.circular(6.0),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
    );
  }

  static InputDecoration inquiryFormDecoration_2(
      {hintText = "",
      required Function onTap,
      IconData? icon,
      Color? iconColor}) {
    return InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.grey.shade50,
        hintStyle: TextStyle(fontSize: 12.0, color: MyTheme.textfield_grey),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: MyTheme.dark_grey, width: 0.5),
          borderRadius: const BorderRadius.all(
            const Radius.circular(6.0),
          ),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            icon,
            color: iconColor,
            size: 20.0,
          ),
          onPressed: () {
            onTap();
          },
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: MyTheme.accent_color, width: 0.5),
          borderRadius: const BorderRadius.all(
            const Radius.circular(6.0),
          ),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.0));
  }
}
