import 'package:BWC/constant/common_imports.dart';

TextFormField customTxtFormField(
  BuildContext context,
  TextEditingController textFieldController,
  String labelTxt, {
  String? Function(String?)? validator,
  bool isPasswordField = false,
  bool obscureText = true,
  VoidCallback? togglePasswordVisibility,
  bool readOnly = false,
  VoidCallback? onTap,
  Widget? suffixWidget,
  bool isNumberOnly = false,
  bool isDone = false,
}) {
  OutlineInputBorder border(Color color) {
    return OutlineInputBorder(
      borderSide: BorderSide(color: color, width: 1.0),
      borderRadius: BorderRadius.circular(10),
    );
  }

  Widget? buildSuffixIcon() {
    if (isPasswordField) {
      // Password toggle logic
      return IconButton(
        icon: Icon(
          obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        ),
        onPressed: togglePasswordVisibility,
      );
    } else if (suffixWidget != null) {
      // Custom suffix widget logic
      return suffixWidget;
    }
    return null;
  }

  return TextFormField(
    style: const TextStyle(fontSize: 14),
    controller: textFieldController,
    obscureText: isPasswordField ? obscureText : false,
    readOnly: readOnly,
    textInputAction: isDone ? TextInputAction.done : TextInputAction.next,
    keyboardType: isNumberOnly ? TextInputType.number : TextInputType.text,
    decoration: InputDecoration(
      border: border(
        AppColors.txtFieldBorderColor,
      ),
      enabledBorder: border(
        AppColors.txtFieldBorderColor,
      ),
      focusedBorder: border(
        AppColors.txtFieldBorderColor,
      ),
      labelText: labelTxt,
      labelStyle: const TextStyle(color: AppColors.txtFieldBorderColor, fontSize: 12),
      suffixIcon: buildSuffixIcon(),
    ),
    validator: validator,
    onTap: onTap,
  );
}

//Dropdown
InputDecoration _sharedDecoration(String label) {
  return InputDecoration(
    labelText: label,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: AppColors.txtFieldBorderColor, width: 1.0),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(
        color: AppColors.txtFieldBorderColor,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(
        color: AppColors.txtFieldBorderColor,
      ),
    ),
    labelStyle: const TextStyle(color: AppColors.txtFieldBorderColor, fontSize: 12),
  );
}

Widget dropdownFormField({
  context,
  required String label,
  required String? value,
  required List<String> items,
  required ValueChanged<String?> onChanged,
  String? Function(String?)? validator,
}) {
  return DropdownButtonFormField<String>(
    menuMaxHeight: AppRes.h10(context) * 30.0,
    borderRadius: BorderRadius.circular(30),
    icon: const Icon(
      Icons.arrow_drop_down,
      color: AppColors.arrowBackColor,
    ),
    decoration: _sharedDecoration(label),
    value: value,
    style: const TextStyle(color: AppColors.blackTxtColor, fontSize: 14),
    items: items.map((String source) {
      return DropdownMenuItem<String>(
        value: source,
        child: Text(source),
      );
    }).toList(),
    onChanged: onChanged,
    validator: validator,
  );
}
