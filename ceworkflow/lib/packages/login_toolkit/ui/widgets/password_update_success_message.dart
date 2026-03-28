import 'package:ceworkflow/packages/login_toolkit/ui/language_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class PasswordUpdateSuccessMessageScreen extends StatelessWidget {
  const PasswordUpdateSuccessMessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Expanded(
        child: Container(
          padding: EdgeInsets.all(29),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 40.0),
              Text(
                'Your password has been change successfully',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black, fontSize: 25),
              ),
           
              SizedBox(height: 40.0),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, // Background color
                      ),
                      onPressed: () {
                        // Add your login functionality here
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => SelectLanguageScreen()));
                      },
                      child: Text(
                        'Okay',
                        style: TextStyle(color: Colors.white, fontSize: 18),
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
