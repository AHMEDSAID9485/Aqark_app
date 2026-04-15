import 'package:aqark/models/color.dart';
import 'package:aqark/views/Home_views.dart';
import 'package:aqark/widgets/filed_password.dart';
import 'package:flutter/material.dart';

class LogInView extends StatelessWidget {
   LogInView({super.key});
 String email_login = 'ahmedascahmed@gmail.com';
 String pass_login = '1234';
 String enter_email = '0';
String enter_password = '1234';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.second_color,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(50),
                    bottomLeft: Radius.circular(50),
                  ),
                  child: Image.asset(
                    'assets/images/basic/logo_app_login.png',
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),
                Positioned(
                  left: 93,
                  right: 60,
                  bottom: 1,
                  child: Text(
                    'Unlock Your',
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  ),
                ),
              ],
            ),
            Text(
              'DreamHome',
              style: TextStyle(fontSize: 30, color: AppColor.prim_color),
            ),
            Text(
              'Sign in to manage your property search',
              style: TextStyle(fontSize: 15, color: AppColor.third_color),
            ),
            SizedBox(height: 20),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    'Email',
                    style: TextStyle(fontSize: 18, color: AppColor.third_color),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: TextField(
                    onSubmitted: (value) {
                      enter_email = value;
                    },
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter your email',
                      hintStyle: TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Color(0xFF1E2A24),
        
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.white, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
        
                      suffixIcon: Icon(Icons.email, color: Colors.white70),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8,),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Password',
                        style: TextStyle(fontSize: 18, color: AppColor.third_color),
                      ),
                       Text(
                        'Forget Password?',
                        style: TextStyle(fontSize: 10, color: AppColor.prim_color),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: PasswordField(),
                ),
              ],
            ),
          SizedBox(height: 15,)
          ,Padding(
            padding: const EdgeInsets.symmetric(horizontal: 90),
            child: GestureDetector(
              onTap: () {
                if(true){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (c){
                    return HomeScreen();
                  }));
                }
              },
              child: Container(
                alignment: Alignment.center,
                height: 40,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColor.prim_color
                ),
                child: Text('Log In',style: TextStyle(
                  color: AppColor.second_color,
                  fontSize: 20
                ),),
              ),
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              children: [
               Container(
                height: 2,
                width: 77,
                color: const Color.fromARGB(255, 48, 48, 48),
               ),
               Text(' Or continue with ',style: TextStyle(
                  color: AppColor.third_color,
                  fontSize: 15
                ),),
                 Container(
                height: 2,
                width: 77,
                color: const Color.fromARGB(255, 45, 45, 45),
               ),
              ],
            ),
          )
          ,SizedBox(height: 12,)
          ,Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 45,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                color: Colors.black,
                ),
                child: Image.asset('assets/images/basic/images.png'),
              ),SizedBox(width: 7,),
               Container(
                height: 45,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                color: Colors.black,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(1),
                  child: Image.asset('assets/images/basic/round-blue-facebook-logo-with-white-thick-border-and-long-shadow-on-a-transparent-background-free-png.png'),
                ),
              )
            ],
          ),SizedBox(height: 25,)
          ,Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               Text('Dont have an account? ',style: TextStyle(
                  color: AppColor.third_color,
                  fontSize: 17
                ),),
                 Text('Create an account',style: TextStyle(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontSize: 18,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColor.prim_color,
                  decorationThickness: 2
                ),),
            ],
          )
          ],
        ),
      ),
    );
  }
}
