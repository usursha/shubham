import 'package:ceworkflow/app/view/screens/Dashboard/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageSuccessMessageScreen extends ConsumerWidget {
  const LanguageSuccessMessageScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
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
                'Your Communication language has been set',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black, fontSize: 25),
              ),
              SizedBox(height: 20.0),
              Text(
                'If you want to adjust it in the future, Visit \nMy Profile/ Set Language',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 18),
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

                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Dashboard()));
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
