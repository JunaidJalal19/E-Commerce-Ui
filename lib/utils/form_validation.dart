class FormValidation {
  FormValidation._();

  static String? emailValidation(String? value) {

    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.com$');

    if(value == null || value.trim().isEmpty) {
      return "Please enter email.";
    }

    if(!regex.hasMatch(value)) {
      return "Enter valid email.";
    }


    return null;
  }


  static String? passwordValidation(String? value) {

    final passReg = RegExp( r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#$%^&*(),.?":{}|<>]).{6,}$');

    if (value == null || value.trim().isEmpty) {
      return "Please enter your password";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Enter at least one uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Enter at least one lowercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Enter at least one number";
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return "Enter at least one special character";
    }

    // Final combined validation
    if (!passReg.hasMatch(value)) {
      return "Please enter a valid password";
    }

    return null;
  }


  static String? confirmPasswordValidation(String? value, String password) {

    if (value == null || value.trim().isEmpty) {
      return "Please re-enter your password";
    }

    if(value != password) {
      return "Invalid password";
    }

    return null;
  }


}
