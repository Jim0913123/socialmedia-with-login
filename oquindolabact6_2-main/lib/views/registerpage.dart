import 'package:flutter/material.dart';
import 'package:oquindolabact6_2/model/account.dart';
import 'package:oquindolabact6_2/model/userdata.dart';
import 'package:oquindolabact6_2/views/loginform.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController changepasswordController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController civilstatusController = TextEditingController();
  TextEditingController birthdateController = TextEditingController();
  late String errormessage;
  late bool isError;

  void initState() {
    super.initState();
    errormessage = "";
    isError = false;
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    changepasswordController.dispose();
    genderController.dispose();
    civilstatusController.dispose();
    birthdateController.dispose();
    super.dispose();
  }

  void checkRegister(
    String name,
    String username,
    String email,
    String password,
    String changepassword,
    String gender,
    String civilstatus,
    String birthdate,
  ) {
    setState(() {
      if (name == "") {
        errormessage = "Please enter your name";
        isError = true;
      } else if (username == "") {
        errormessage = "Please enter your username";
        isError = true;
      } else if (email == "") {
        errormessage = "Please enter your email";
        isError = true;
      } else if (password == "") {
        errormessage = "Please enter your password";
        isError = true;
      } else if (changepassword == "") {
        errormessage = "Please confirm your password";
        isError = true;
      } else if (gender == "") {
        errormessage = "Please enter your gender";
        isError = true;
      } else if (birthdate == "") {
        errormessage = "Please enter your birthdate";
        isError = true;
      } else if (civilstatus == "") {
        errormessage = "Please enter your civil status";
        isError = true;
      } else if (password != changepassword) {
        errormessage = "Passwords do not match";
        isError = true;
      } else {
        errormessage = "";
        isError = false;
        Userdata().registerAccount(
          Account(
            name: name,
            username: username,
            email: email,
            img: "assets/profiles/default.png",
            numFollowers: "0",
            numPosts: "0",
            numFollowing: "0",
            numFriends: "0",
            password: password,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginForm()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: ListView(
          shrinkWrap: true,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Register', style: txtstyle),
                  const SizedBox(height: 15),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Name',
                      prefixIcon: Icon(Icons.account_box),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: usernameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Username',
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    obscureText: true,
                    controller: passwordController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Password',
                      prefixIcon: Icon(Icons.lock),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    obscureText: true,
                    controller: changepasswordController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Confirm Password',
                      prefixIcon: Icon(Icons.lock_reset),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: genderController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Gender',
                      prefixIcon: Icon(Icons.male),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: civilstatusController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Civil Status',
                      prefixIcon: Icon(Icons.social_distance),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: birthdateController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Enter Birth',
                      prefixIcon: Icon(Icons.date_range),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      checkRegister(
                        nameController.text,
                        usernameController.text,
                        emailController.text,
                        passwordController.text,
                        changepasswordController.text,
                        genderController.text,
                        civilstatusController.text,
                        birthdateController.text,
                      );
                    },
                    child: Text('REGISTER', style: txtstyle2),
                  ),
                  const SizedBox(height: 15),
                  (isError)
                      ? Text(errormessage, style: errormessagestyle)
                      : Container(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
