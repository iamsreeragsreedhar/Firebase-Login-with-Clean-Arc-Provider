class Textvalidator {
  String? checkuser(String? user) {
    if (user == null || user.isEmpty) {
      return "Username is required";
    } else {
      return null;
    }
  }

  String? checkMail(String? mail) {
    if (mail!.isEmpty || mail == null) {
      return "Email is Required";
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(mail)) {
      return "Enter a valid email";
    }
    ;
    return null;
  }

  String? chekPassword(String? pass) {
    if (pass == null || pass.isEmpty) {
      return "password is required";
    }
    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$');
    if (!passwordRegex.hasMatch(pass)) {
      return "Password must be min 8 chars, include 1 uppercase, 1 number, and 1 special character";
    }
    return null;
  }

 
}