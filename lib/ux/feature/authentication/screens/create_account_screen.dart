import 'package:flutter/material.dart';
import 'package:hello_world/ux/shared/primary_button.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  String fullName = "";
  String phoneNumber = "";
  String password = "";
  String location = "";
  String dateOfBirth = "";

  bool get isFormComplete =>
      fullName.isNotEmpty &&
      phoneNumber.isNotEmpty &&
      password.isNotEmpty &&
      location.isNotEmpty &&
      dateOfBirth.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 10,
                  bottom: 16,
                ),
                child: Column(
                  children: [
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                      ),
                    ),

                    SizedBox(height: 24),

                    Text(
                      "Provide your credentials below to get your account created. Some of these can be changed at any time in your user profile",
                      textAlign: TextAlign.center,
                    ),

                    Expanded(
                      child: ListView(
                        children: [
                          SizedBox(height: 32),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Full Name"),

                              SizedBox(height: 2),

                              TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    fullName = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter your full name",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Color(0xFFD8D8DD),
                                    ),
                                  ),
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 32),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Phone Number"),

                              SizedBox(height: 2),

                              TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    phoneNumber = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter your phone number",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Color(0xFFD8D8DD),
                                    ),
                                  ),
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 32),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Password"),

                              SizedBox(height: 2),

                              TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    password = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Enter your password",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Color(0xFFD8D8DD),
                                    ),
                                  ),
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 32),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Location"),

                              SizedBox(height: 2),

                              TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    location = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Choose your location",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Color(0xFFD8D8DD),
                                    ),
                                  ),
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 32),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Date of Birth"),

                              SizedBox(height: 2),

                              TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    dateOfBirth = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Choose your date of birth",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Color(0xFFD8D8DD),
                                    ),
                                  ),
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: PrimaryButton(
                onTap: () {},
                buttonText: "Submit",
                enabled: isFormComplete,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
