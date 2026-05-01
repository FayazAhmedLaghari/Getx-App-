import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'loginController.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  LoginController loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Login Screen'),
          SizedBox(height: 20),
          TextField(
            onChanged: (value) {
              loginController.username.value = value;
            },
            decoration: InputDecoration(
              labelText: 'Username',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            obscureText: true,
            onChanged: (value) {
              loginController.password.value = value;
            },
            decoration: InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Handle login logic here
              loginController.loginApi();
              print('Username: ${loginController.username.value}');
              print('Password: ${loginController.password.value}');
              Get.snackbar('Login', 'Login Successfully',
                  colorText: Colors.white, backgroundColor: Colors.green);
            },
            child: Text('Login'),
          ),
        ],
      ),
    );
  }
}
