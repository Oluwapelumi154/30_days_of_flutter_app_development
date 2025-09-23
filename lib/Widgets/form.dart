import 'package:flutter/material.dart';

class FormWidget extends StatefulWidget {
  const FormWidget({super.key});

  @override
  State<FormWidget> createState() => _FormWidgetState();
}

class _FormWidgetState extends State<FormWidget> {
  final _formKey = GlobalKey<FormState>();
  String firstName = '';
  String lastName = "";
  String email = "";
  String password = "";
  bool isPasswordVisible = true;
  void submitHandler() {
    final isValid = _formKey.currentState!.validate();
    if (isValid) {
      _formKey.currentState!.save();
      submitForm();
    } else {
      print('Error');
    }
  }

  void submitForm() {
    print(firstName);
    print(lastName);
    print(email);
    print(password);
  }

  void togglePasswordVisibilty() {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('Form Widdget'),
          backgroundColor: Colors.white,
        ),
        body: Center(
          child: Form(
            key: _formKey,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              margin: EdgeInsets.only(top: 15),
              child: Column(
                children: [
                  TextFormField(
                    key: ValueKey("firstName"),
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return 'First Name Should Not be Empty';
                      } else {
                        return null;
                      }
                    },
                    onSaved: (value) {
                      firstName = value.toString();
                    },
                    decoration: InputDecoration(
                        filled: true,
                        hintText: 'Enter First Name',
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderSide: BorderSide(),
                            borderRadius: BorderRadius.circular(10))),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    key: ValueKey("lastName"),
                    onSaved: (value) {
                      lastName = value.toString();
                    },
                    validator: (value) {
                      if (value.toString().isEmpty) {
                        return 'Last Name is a required Field';
                      } else {
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                        filled: true,
                        hintText: "Enter Last Name",
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderSide: BorderSide(),
                            borderRadius: BorderRadius.circular(10))),
                  ),
                  SizedBox(height: 25),
                  TextFormField(
                      key: ValueKey("email"),
                      onSaved: (value) {
                        email = value.toString();
                      },
                      validator: (value) {
                        if (value.toString().isEmpty) {
                          return "Email is a required field";
                        } else {
                          return null;
                        }
                      },
                      decoration: InputDecoration(
                          filled: true,
                          hintText: "Enter Email",
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                              borderSide: BorderSide(),
                              borderRadius: BorderRadius.circular(10)))),
                  SizedBox(height: 25),
                  TextFormField(
                    key: ValueKey("password"),
                    validator: (value) {
                      if (value.toString().length <= 5) {
                        return "Minimum length of password should be 6";
                      } else {
                        return null;
                      }
                    },
                    onSaved: (value) {
                      password = value.toString();
                    },
                    decoration: InputDecoration(
                        filled: true,
                        hintText: "Enter your Password",
                        suffixIcon: GestureDetector(
                          onTap: togglePasswordVisibilty,
                          child: isPasswordVisible
                              ? Icon(Icons.visibility_off)
                              : Icon(Icons.visibility),
                        ),
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                            borderSide: BorderSide(),
                            borderRadius: BorderRadius.circular(10))),
                    obscureText: isPasswordVisible,
                  ),
                  SizedBox(height: 15),
                  Container(
                    height: 50,
                    margin: EdgeInsets.only(top: 20),
                    width: double.maxFinite,
                    child: ElevatedButton(
                        onPressed: submitHandler,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrange,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        child: Text('Submit',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500))),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
