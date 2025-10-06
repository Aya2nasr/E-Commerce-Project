import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const Project());
}

class Project extends StatelessWidget {
  const Project({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LogoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

//Making the"Logo page".
class LogoPage extends StatefulWidget {
  const LogoPage({super.key});
  @override
  State<LogoPage> createState() => _LogoPageState();
}

//Making timer for the logo page.
class _LogoPageState extends State<LogoPage> {
  @override
  void initState() {
    super.initState();
    Timer(
        const Duration(seconds: 8),
        () => Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const LoginPage())));
  }

//Making a circular logo image.
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircleAvatar(
          radius: 100,
          backgroundImage: AssetImage('images/project logo.png'),
        ),
      ),
    );
  }
}

//Making the "Login page".
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  //Declaring variables.
  bool pass = true;
  bool checkBox = true;
  Icon ic = const Icon(Icons.visibility_off);
  Icon check = const Icon(Icons.check_box_outline_blank);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Making the appbar of the login page.
      appBar: AppBar(
        title: const Text(
          "Login to your \nTrash Boot Account!",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0XFF61b06e),
      ),
      //Making column.
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Make a place for "the phone or email".
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 25),
              child: Text(
                'Phone or Email',
                style: TextStyle(
                  color: Color(0xFF6C8090),
                  fontSize: 19,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: SizedBox(
                width: 350,
                height: 56,
                child: TextFormField(
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        width: 2,
                        color: const Color(0xff4A484F).withOpacity(0.2),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        width: 2,
                        color: const Color(0xff4A484F).withOpacity(0.2),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            //Make a place for "password".
            const Padding(
              padding: EdgeInsets.only(top: 30, left: 20),
              child: Text(
                'password',
                style: TextStyle(
                  color: Color(0xFF6C8090),
                  fontSize: 19,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, left: 20),
              child: SizedBox(
                width: 350,
                height: 56,
                child: TextFormField(
                  obscureText: pass,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          //Make if statement to display "the password" or not.
                          pass = !pass;
                          if (pass == true) {
                            ic = const Icon(Icons.visibility_off);
                          } else {
                            ic = const Icon(Icons.remove_red_eye_outlined);
                          }
                        });
                      },
                      icon: ic,
                      color: const Color(0XFF61b06e),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        width: 2,
                        color: const Color(0xff4A484F).withOpacity(0.2),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(
                        width: 2,
                        color: const Color(0xff4A484F).withOpacity(0.2),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, left: 15, right: 20),
              //Making row.
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          //Make if statement to display "remember me" or not.
                          checkBox = !checkBox;
                          if (checkBox == false) {
                            check = const Icon(
                                Icons.check_box_outline_blank_outlined);
                          } else {
                            check = const Icon(Icons.check_box_outlined);
                          }
                        });
                      },
                      //Make a place for "remember me".
                      icon: check,
                      color: const Color(0XFF61b06e),
                    ),
                    const Text(
                      'Remeber Me',
                      style: TextStyle(fontSize: 16),
                    )
                  ]),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ResetPassword()));
                    },
                    //Make a place for "forget password".
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(color: Color(0XFF61b06e), fontSize: 16),
                    ),
                  )
                ],
              ),
            ),
            //Make a place for "login" button.
            Padding(
              padding: const EdgeInsets.only(top: 30, left: 20),
              child: MaterialButton(
                onPressed: () {},
                color: const Color(0XFF61b06e),
                minWidth: 350,
                height: 56,
                shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: const Color(0xff4A484F).withOpacity(0.2)),
                    borderRadius: BorderRadius.circular(25)),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HomePage()));
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
            ),
            //Making "or continue with".
            const Padding(
              padding: EdgeInsets.only(top: 50),
              child: Center(
                child: Text(
                  'Or continue with',
                  style: TextStyle(
                    color: Color(0xFF6C8090),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            //Making "Login with google".
            Padding(
              padding: const EdgeInsets.only(top: 15, left: 20, right: 20),
              child: MaterialButton(
                onPressed: () {},
                color: Colors.white,
                minWidth: 350,
                height: 56,
                shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: const Color(0xff4A484F).withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(25)),
                child: Row(
                  children: [
                    Image.asset(
                      'images/google.logo.png',
                      width: 50,
                      height: 40,
                    ),
                    const SizedBox(
                      width: 50,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const GooglePage()));
                      },
                      child: const Text(
                        'Login with Google',
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //Making "Login with facebook".
            Padding(
              padding: const EdgeInsets.only(top: 22, left: 20, right: 20),
              child: MaterialButton(
                onPressed: () {},
                color: Colors.white,
                minWidth: 350,
                height: 56,
                shape: RoundedRectangleBorder(
                    side: BorderSide(
                        color: const Color(0xff4A484F).withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(25)),
                child: Row(
                  children: [
                    Image.asset(
                      'images/facebook_logo.png',
                      width: 45,
                      height: 25,
                    ),
                    const SizedBox(
                      width: 50,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const FacebookPage()));
                      },
                      child: const Text(
                        'Login with Facebook',
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 30, left: 65, right: 20),
              //Make row.
              child: Row(
                children: [
                  //Add text "Do not have an account".
                  const Text(
                    'Do not have an account?',
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const SignUpPage()));
                    },
                    //Add text "Sign up".
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(color: Color(0XFF61b06e), fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//Making the "Reset password page".
class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Make the appbar.
      appBar: AppBar(
        //Make column.
        title: const Column(
          children: [
            SizedBox(
              width: 300,
              height: 25,
              //Add text in the appbar.
              child: Text(
                "Forgot Your Password?",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(
              height: 25,
              width: 300,
              //Add text in the appbar.
              child: Text(
                "Please enter your registered mobile number to reset \nyour password",
                style: TextStyle(fontSize: 10, color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0XFF61b06e),
        leading: const BackButton(),
      ),
      //Make column.
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Make a place for "Mobile number".
          const Padding(
            padding: EdgeInsets.only(top: 30, left: 20),
            child: Text(
              'Mobile Number',
              style: TextStyle(
                color: Color(0xFF6C8090),
                fontSize: 20,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 20),
            child: SizedBox(
              width: 340,
              height: 56,
              child: TextFormField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          //Make a place for "Get OTP".
          Padding(
            padding: const EdgeInsets.only(top: 420, left: 20),
            child: MaterialButton(
              onPressed: () {},
              color: const Color(0XFF61b06e),
              minWidth: 350,
              height: 40,
              shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: const Color(0xff4A484F).withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(25)),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ConfirmPage()));
                },
                child: const Text(
                  'Get OTP',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Making the "Confirm page".
class ConfirmPage extends StatelessWidget {
  const ConfirmPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

//Makinng the "Google page".
class GooglePage extends StatefulWidget {
  const GooglePage({super.key});
  @override
  State<GooglePage> createState() => _GooglePageState();
}

class _GooglePageState extends State<GooglePage> {
  //Declaring variables.
  bool pass = true;
  Icon ic = const Icon(Icons.visibility_off);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Make the appbar.
      appBar: AppBar(
        //Add text in the appbar.
        title: const Text(
          "Login with Google",
          selectionColor: Colors.white,
        ),
        backgroundColor: const Color(0XFF61b06e),
        leading: const BackButton(),
      ),
      //Make column.
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Make a place for "Email".
          const Padding(
            padding: EdgeInsets.only(left: 20, top: 25),
            child: Text(
              'Email',
              style: TextStyle(
                color: Color(0xFF6C8090),
                fontSize: 19,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 10),
            child: SizedBox(
              width: 350,
              height: 56,
              child: TextFormField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          //Make a place for "Password".
          const Padding(
            padding: EdgeInsets.only(top: 30, left: 20),
            child: Text(
              'password',
              style: TextStyle(
                color: Color(0xFF6C8090),
                fontSize: 19,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 20),
            child: SizedBox(
              width: 350,
              height: 56,
              child: TextFormField(
                obscureText: pass,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {
                      //Make if statement to display "the password" or not.
                      setState(() {
                        pass = !pass;
                        if (pass == true) {
                          ic = const Icon(Icons.visibility_off);
                        } else {
                          ic = const Icon(Icons.remove_red_eye_outlined);
                        }
                      });
                    },
                    icon: ic,
                    color: const Color(0XFF61b06e),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          //Make the "Login" button.
          Padding(
            padding: const EdgeInsets.only(top: 70, left: 20),
            child: MaterialButton(
              onPressed: () {},
              color: const Color(0XFF61b06e),
              minWidth: 350,
              height: 56,
              shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: const Color(0xff4A484F).withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(25)),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomePage()));
                },
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Making the "Facebook page".
class FacebookPage extends StatefulWidget {
  const FacebookPage({super.key});
  @override
  State<FacebookPage> createState() => _FacebookPageState();
}

class _FacebookPageState extends State<FacebookPage> {
  //Declaring variables.
  bool pass = true;
  Icon ic = const Icon(Icons.visibility_off);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Make the appbar.
      appBar: AppBar(
        //Add text in the appbar.
        title: const Text(
          "Login with Facebook",
          selectionColor: Colors.white,
        ),
        backgroundColor: const Color(0XFF61b06e),
        leading: const BackButton(),
      ),
      //Make column.
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Make a place for "Phone or Email".
          const Padding(
            padding: EdgeInsets.only(left: 20, top: 25),
            child: Text(
              'Phone or Email',
              style: TextStyle(
                color: Color(0xFF6C8090),
                fontSize: 19,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 10),
            child: SizedBox(
              width: 350,
              height: 56,
              child: TextFormField(
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          //Make a place for "Password".
          const Padding(
            padding: EdgeInsets.only(top: 30, left: 20),
            child: Text(
              'password',
              style: TextStyle(
                color: Color(0xFF6C8090),
                fontSize: 19,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 20),
            child: SizedBox(
              width: 350,
              height: 56,
              child: TextFormField(
                obscureText: pass,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    onPressed: () {
                      //Make if statement to display "the password" or not.
                      setState(() {
                        pass = !pass;
                        if (pass == true) {
                          ic = const Icon(Icons.visibility_off);
                        } else {
                          ic = const Icon(Icons.remove_red_eye_outlined);
                        }
                      });
                    },
                    icon: ic,
                    color: const Color(0XFF61b06e),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(
                      width: 2,
                      color: const Color(0xff4A484F).withOpacity(0.2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          //Make a place for "Login" button.
          Padding(
            padding: const EdgeInsets.only(top: 70, left: 20),
            child: MaterialButton(
              onPressed: () {},
              color: const Color(0XFF61b06e),
              minWidth: 350,
              height: 56,
              shape: RoundedRectangleBorder(
                  side: BorderSide(
                      color: const Color(0xff4A484F).withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(25)),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomePage()));
                },
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

//Making the "Sign up page".
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  //Declaring variables.
  bool pass = true;
  bool checkBox = true;
  Icon ic = const Icon(Icons.visibility_off);
  Icon check = const Icon(Icons.check_box_outline_blank);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Make the appbar.
      appBar: AppBar(
        //Add text in the appbar.
        title: const Text(
          "Create Your \nTrash Boot Account!",
          selectionColor: Colors.white,
        ),
        backgroundColor: const Color(0XFF61b06e),
        leading: const BackButton(),
      ),
      //Make column.
      body: SingleChildScrollView(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Make a place for "First name".
              const Padding(
                padding: EdgeInsets.only(left: 20, top: 25),
                //Make row.
                child: Row(
                  children: [
                    Text(
                      'First Name',
                      style: TextStyle(
                        color: Color(0xFF6C8090),
                        fontSize: 19,
                      ),
                    ),
                    //Make a place for "Last name".
                    Padding(
                      padding: EdgeInsets.only(left: 100),
                      child: Text(
                        'Last Name',
                        style: TextStyle(
                          color: Color(0xFF6C8090),
                          fontSize: 19,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              //For "First name".
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 150,
                      height: 35,
                      child: TextFormField(
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide(
                              width: 2,
                              color: const Color(0xff4A484F).withOpacity(0.2),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide(
                              width: 2,
                              color: const Color(0xff4A484F).withOpacity(0.2),
                            ),
                          ),
                        ),
                      ),
                    ),
                    //For "Last name".
                    Padding(
                      padding: const EdgeInsets.only(left: 40, right: 5),
                      child: SizedBox(
                        width: 150,
                        height: 35,
                        child: TextFormField(
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(
                                width: 2,
                                color: const Color(0xff4A484F).withOpacity(0.2),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(
                                width: 2,
                                color: const Color(0xff4A484F).withOpacity(0.2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              //Make a place for "Phone number".
              const Padding(
                padding: EdgeInsets.only(left: 20, top: 25),
                child: Text(
                  'Phone Number',
                  style: TextStyle(
                    color: Color(0xFF6C8090),
                    fontSize: 19,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 10),
                child: SizedBox(
                  width: 350,
                  height: 35,
                  child: TextFormField(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              //Make a place for "Email address".
              const Padding(
                padding: EdgeInsets.only(left: 20, top: 25),
                child: Text(
                  'Email Address',
                  style: TextStyle(
                    color: Color(0xFF6C8090),
                    fontSize: 19,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 10),
                child: SizedBox(
                  width: 350,
                  height: 35,
                  child: TextFormField(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              //Make a place for "Password".
              const Padding(
                padding: EdgeInsets.only(top: 30, left: 20),
                child: Text(
                  'password',
                  style: TextStyle(
                    color: Color(0xFF6C8090),
                    fontSize: 19,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 20),
                child: SizedBox(
                  width: 350,
                  height: 35,
                  child: TextFormField(
                    obscureText: pass,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          //Make if statement to display "the password" or not.
                          setState(() {
                            pass = !pass;
                            if (pass == true) {
                              ic = const Icon(Icons.visibility_off);
                            } else {
                              ic = const Icon(Icons.remove_red_eye_outlined);
                            }
                          });
                        },
                        icon: ic,
                        color: const Color(0XFF61b06e),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              //Make a place for "Confirm password".
              const Padding(
                padding: EdgeInsets.only(top: 30, left: 20),
                child: Text(
                  'Confirm password',
                  style: TextStyle(
                    color: Color(0xFF6C8090),
                    fontSize: 19,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 20),
                child: SizedBox(
                  width: 350,
                  height: 35,
                  child: TextFormField(
                    obscureText: pass,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            //Make if statement to display "the password" or not
                            pass = !pass;
                            if (pass == true) {
                              ic = const Icon(Icons.visibility_off);
                            } else {
                              ic = const Icon(Icons.remove_red_eye_outlined);
                            }
                          });
                        },
                        icon: ic,
                        color: const Color(0XFF61b06e),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(
                          width: 2,
                          color: const Color(0xff4A484F).withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              //Make a place for "Agree to terms and conditions".
              Padding(
                padding: const EdgeInsets.only(top: 10, left: 15, right: 20),
                //Make row.
                child: Row(children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        //make if statement to display or not.
                        checkBox = !checkBox;
                        if (checkBox == false) {
                          check = const Icon(
                              Icons.check_box_outline_blank_outlined);
                        } else {
                          check = const Icon(Icons.check_box_outlined);
                        }
                      });
                    },
                    icon: check,
                    color: const Color(0XFF61b06e),
                  ),
                  const Text(
                    'Agree to Terms and Conditions',
                    style: TextStyle(fontSize: 16),
                  )
                ]),
              ),
              //Make "Create account" button.
              Padding(
                padding: const EdgeInsets.only(top: 30, left: 20),
                child: MaterialButton(
                  onPressed: () {},
                  color: const Color(0XFF61b06e),
                  minWidth: 350,
                  height: 35,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(
                          color: const Color(0xff4A484F).withOpacity(0.2)),
                      borderRadius: BorderRadius.circular(25)),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HomePage()));
                    },
                    child: const Text(
                      'Create Account',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ]),
      ),
    );
  }
}
