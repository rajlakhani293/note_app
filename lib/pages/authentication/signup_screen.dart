import 'package:flutter/material.dart';
import 'package:note_app/widgets/custom_textField.dart';

import '../../domain/app_routes.dart';


class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16,
            top: 15,
            right: 16,
            bottom: 20,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "what's your basic info?",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(children: [Text('Let us know how to properly address you')]),

              SizedBox(height: 40),
              CustomTextField(
                label: 'First Name',
                hintText: 'Enter your first name',
                icon: Icons.person_2,
              ),
              SizedBox(height: 20),
              CustomTextField(
                label: 'Last Name',
                hintText: 'Enter your last name',
                icon: Icons.person_2,
              ),
              SizedBox(height: 20),
              CustomTextField(
                label: 'Email',
                hintText: 'Enter your email',
                icon: Icons.alternate_email,
              ),
              SizedBox(height: 20),
              CustomTextField(
                label: 'Recovery Email',
                hintText: 'Enter your recovery email',
                icon: Icons.email_outlined,
              ),

              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.upper_navigation_bar_screen);
                    },
                    icon: Text('Next', style: TextStyle(color: Colors.white)),
                    label: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 16,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
