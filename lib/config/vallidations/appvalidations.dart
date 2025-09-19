

class AppVallidation {

  static emailvalidation(String email){
    if(email == null || email.isEmpty){
      return "Please enter email";
    }
    return null;
  }

  static passwordvallidation(String password){
    if(password == null || password.isEmpty){
      return "Please enter password";
    }else if(password.length < 6){
      return "Please enter greater than 6 digit password";
    }
    return null;
  }

  static usernamevalidation(String username){
    if(username.isEmpty){
      return "Please enter username";
    }else if(username.length > 20){
      return "Please enter small username";
    }
    return null;
  }

  static phonenumbervaldation(String phone){
    // String validphone = RegExp(r"\d{12}") ;
    if(phone.isEmpty){
     return "Please enter phone number";
    }else if(phone.length > 10){
      return "Please enter valid phone number";
    }
    return null;
  }

}