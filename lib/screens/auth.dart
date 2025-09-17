import 'package:flutter/material.dart';


class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _form = GlobalKey<FormState>();
  var _isLogin = false;
  var _enteredEmail='';
  var _enteredPassword='';

  void _submit(){
    
      final isValid = _form.currentState!.validate(); 
      if(isValid){
        _form.currentState!.save();
        //we will send data to server later
      }  

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(
        shape: Border.all(color: const Color.fromARGB(187, 0, 0, 0), width: 3),
        leading: Icon(Icons.call_end_sharp, color: Colors.white),
        title: const Text(
          'Login ',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 16, 91, 18),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.only(
                  top: 1,
                  bottom: 1,
                  left: 100,
                  right: 100,
                ),
                width: 200,

                child: Image.asset('assets/images/chat.png', scale: 6),
              ),
              SizedBox(height: 20),
              Card(
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.black, width: 3),
                  borderRadius: BorderRadius.circular(8),
                ),
                margin: EdgeInsets.all(15),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Form(
                      key: _form,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            decoration: InputDecoration(labelText: "Email"),
                            keyboardType: TextInputType.emailAddress,
                            autocorrect: false,
                            textCapitalization: TextCapitalization.none,
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty ||
                                  !value.contains('@')) {return 'enter valid email';}return null;
                            },
                            onSaved: (value){
                              _enteredEmail=value!;
                            },
                          ),
                          TextFormField(
                            decoration: InputDecoration(labelText: "Password"),
                            obscureText: true,
                            validator: (value) {
                              if (value == null ||
                                  value.trim().length<8 ) {return 'password must be less than 8 ';}return null;
                            },
                            onSaved: (value){
                              _enteredPassword=value!;
                            },
                          ),
                          SizedBox(height: 40),
                          ElevatedButton(
                            onPressed: _submit ,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                7,
                                134,
                                18,
                              ),
                            ),
                            child: Text(
                              _isLogin ? 'Login' : 'Sign up',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isLogin = !_isLogin;
                              });
                            },
                            child: Text(
                              _isLogin
                                  ? 'Create new account'
                                  : 'I already have an account',
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                decorationThickness: 1,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
