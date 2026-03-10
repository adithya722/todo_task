    // // import 'package:firebase_auth/firebase_auth.dart';
    // // import 'package:flutter/material.dart';
    // // import 'package:todo_firebase_app/provider/auth_provider.dart';
    // // import 'package:google_sign_in/google_sign_in.dart';
    // // import 'home_page.dart';
    // // import 'package:flutter/foundation.dart';

    // // class LoginPage extends StatefulWidget {

    // //   @override
    // //   State<LoginPage> createState() => _LoginPageState();
    // // }

    // // class _LoginPageState extends State<LoginPage> {
    // //   final FirebaseAuth _auth = FirebaseAuth.instance;

    // //   final emailController = TextEditingController();

    // //   final passController = TextEditingController();

    // //   // Email login
    // //   login() async {
    // //     await _auth.signInWithEmailAndPassword(
    // //       email: emailController.text,
    // //       password: passController.text,
    // //     );
    // //   }

    // //   // Google SignIn
    // //   @override
    // //   Widget build(BuildContext context) {
    // //     return Scaffold(
    // //       appBar: AppBar(title: Text("Login")),
    // //       body: Column(
    // //         children: [

    // //           TextField(
    // //             controller: emailController,
    // //             decoration: InputDecoration(labelText: "Email"),
    // //           ),

    // //           TextField(
    // //             controller: passController,
    // //             decoration: InputDecoration(labelText: "Password"),
    // //           ),

    // //           ElevatedButton(
    // //             onPressed: () async {
    // //               await login();
    // //               Navigator.push(context,
    // //                   MaterialPageRoute(builder: (_) => HomePage()));
    // //             },
    // //             child: Text("Login"),
    // //           ),
    // // ElevatedButton.icon(
    // //   onPressed: () async {
    // //     try {

    // //       if (kIsWeb) {
    // //         // Web login
    // //         GoogleAuthProvider googleProvider = GoogleAuthProvider();

    // //         await FirebaseAuth.instance.signInWithPopup(googleProvider);

    // //       } else {
    // //         // Android login
    // //         final GoogleSignInAccount? googleUser =
    // //             await GoogleSignIn().signIn();

    // //         if (googleUser == null) return;

    // //         final GoogleSignInAuthentication googleAuth =
    // //             await googleUser.authentication;

    // //         final credential = GoogleAuthProvider.credential(
    // //           accessToken: googleAuth.accessToken,
    // //           idToken: googleAuth.idToken,
    // //         );

    // //         await FirebaseAuth.instance.signInWithCredential(credential);
    // //       }

    // //       Navigator.push(
    // //         context,
    // //         MaterialPageRoute(builder: (_) => HomePage()),
    // //       );

    // //     } catch (e) {
    // //       ScaffoldMessenger.of(context).showSnackBar(
    // //         SnackBar(content: Text("Error: $e")),
    // //       );
    // //     }
    // //   },

    // //   label: const Text('Continue with Google'),

    // //   style: ElevatedButton.styleFrom(
    // //     backgroundColor: Colors.white,
    // //     foregroundColor: Colors.black,
    // //   ),
    // // )
    // //         ],
    // //       ),
    // //     );
    // //   }
    // // }










    // import 'package:flutter/material.dart';
    // import 'package:firebase_auth/firebase_auth.dart';
    // import 'package:google_sign_in/google_sign_in.dart';
    // import 'package:flutter/foundation.dart';
    // import 'package:todo_firebase_app/screen/signup_page.dart';
    // import 'home_page.dart';

    // class LoginPage extends StatefulWidget {
    //   const LoginPage({super.key});

    //   @override
    //   State<LoginPage> createState() => _LoginPageState();
    // }

    // class _LoginPageState extends State<LoginPage> {

    //   final FirebaseAuth _auth = FirebaseAuth.instance;

    //   final emailController = TextEditingController();
    //   final passController = TextEditingController();

    //   // LOGIN
    //   Future login() async {
    //     try {

    //       await _auth.signInWithEmailAndPassword(
    //         email: emailController.text.trim(),
    //         password: passController.text.trim(),
    //       );

    //       Navigator.pushReplacement(
    //         context,
    //         MaterialPageRoute(builder: (_) => HomePage()),
    //       );

    //     } on FirebaseAuthException catch (e) {

    //       String message = "Login Failed";

    //       if (e.code == 'user-not-found') {
    //         message = "User not found";
    //       } else if (e.code == 'wrong-password') {
    //         message = "Wrong password";
    //       }

    //       ScaffoldMessenger.of(context)
    //           .showSnackBar(SnackBar(content: Text(message)));
    //     }
    //   }

    //   // SIGNUP
    //   Future signUp() async {
    //     try {

    //       await _auth.createUserWithEmailAndPassword(
    //         email: emailController.text.trim(),
    //         password: passController.text.trim(),
    //       );

    //       Navigator.pushReplacement(
    //         context,
    //         MaterialPageRoute(builder: (_) => HomePage()),
    //       );

    //     } on FirebaseAuthException catch (e) {

    //       ScaffoldMessenger.of(context)
    //           .showSnackBar(SnackBar(content: Text(e.message ?? "Signup failed")));
    //     }
    //   }

    //   // GOOGLE SIGN IN
    //   Future googleLogin() async {
    //     try {

    //       if (kIsWeb) {

    //         GoogleAuthProvider googleProvider = GoogleAuthProvider();
    //         await FirebaseAuth.instance.signInWithPopup(googleProvider);

    //       } else {

    //         final GoogleSignInAccount? googleUser =
    //             await GoogleSignIn().signIn();

    //         if (googleUser == null) return;

    //         final GoogleSignInAuthentication googleAuth =
    //             await googleUser.authentication;

    //         final credential = GoogleAuthProvider.credential(
    //           accessToken: googleAuth.accessToken,
    //           idToken: googleAuth.idToken,
    //         );

    //         await FirebaseAuth.instance.signInWithCredential(credential);
    //       }

    //       Navigator.pushReplacement(
    //         context,
    //         MaterialPageRoute(builder: (_) => HomePage()),
    //       );

    //     } catch (e) {

    //       ScaffoldMessenger.of(context)
    //           .showSnackBar(SnackBar(content: Text("Google Login Failed")));
    //     }
    //   }

    //   @override
    //   Widget build(BuildContext context) {

    //     return Scaffold(
    //       appBar: AppBar(title: const Text("Login")),

    //       body: Padding(
    //         padding: const EdgeInsets.all(20),

    //         child: Column(

    //           children: [

    //             TextField(
    //               controller: emailController,
    //               decoration: const InputDecoration(labelText: "Email"),
    //             ),

    //             const SizedBox(height: 10),

    //             TextField(
    //               controller: passController,
    //               obscureText: true,
    //               decoration: const InputDecoration(labelText: "Password"),
    //             ),

    //             const SizedBox(height: 20),

    //             ElevatedButton(
    //               onPressed: login,
    //               child: const Text("Login"),
    //             ),

    //             ElevatedButton(
    //   onPressed: () {
    //     Navigator.push(
    //       context,
    //       MaterialPageRoute(builder: (_) => const SignupPage()),
    //     );
    //   },
    //   child: const Text("Create new account"),
    // ),

    //             const SizedBox(height: 20),

    //             ElevatedButton.icon(
    //               onPressed: googleLogin,
    //               icon: const Icon(Icons.login),
    //               label: const Text("Continue with Google"),
    //               style: ElevatedButton.styleFrom(
    //                 backgroundColor: Colors.white,
    //                 foregroundColor: Colors.black,
    //               ),
    //             ),

    //           ],
    //         ),
    //       ),
    //     );
    //   }
    // }




    import 'package:flutter/material.dart';
    import 'package:firebase_auth/firebase_auth.dart';
    import 'package:google_sign_in/google_sign_in.dart';
    import 'package:flutter/foundation.dart';
    import 'package:todo_firebase_app/screen/signup_page.dart';
    import 'home_page.dart';

    class LoginPage extends StatefulWidget {
      const LoginPage({super.key});

      @override
      State<LoginPage> createState() => _LoginPageState();
    }

    class _LoginPageState extends State<LoginPage> {
      final FirebaseAuth _auth = FirebaseAuth.instance;

      final _emailController = TextEditingController();
      final _passwordController = TextEditingController();
      final _formKey = GlobalKey<FormState>();

      bool _isLoading = false;
      bool _obscurePassword = true;

      Future<void> _login() async {
        if (!_formKey.currentState!.validate()) return;

        setState(() => _isLoading = true);

        try {
          await _auth.signInWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
          );

          if (!mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        } on FirebaseAuthException catch (e) {
          String message = "Login failed";

          switch (e.code) {
            case 'user-not-found':
              message = "No account found with this email";
              break;
            case 'wrong-password':
              message = "Incorrect password";
              break;
            case 'invalid-email':
              message = "Please enter a valid email";
              break;
            case 'user-disabled':
              message = "This account has been disabled";
              break;
            default:
              message = e.message ?? "Authentication error";
          }

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.redAccent,
                duration: const Duration(seconds: 4),
              ),
            );
          }
        } finally {
          if (mounted) {
            setState(() => _isLoading = false);
          }
        }
      }

      Future<void> _googleSignIn() async {
        setState(() => _isLoading = true);

        try {
          if (kIsWeb) {
            GoogleAuthProvider googleProvider = GoogleAuthProvider();
            await _auth.signInWithPopup(googleProvider);
          } else {
            final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

            if (googleUser == null) {
              setState(() => _isLoading = false);
              return;
            }

            final GoogleSignInAuthentication googleAuth =
                await googleUser.authentication;

            final credential = GoogleAuthProvider.credential(
              accessToken: googleAuth.accessToken,
              idToken: googleAuth.idToken,
            );

            await _auth.signInWithCredential(credential);
          }

          if (!mounted) return;

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Google sign-in failed: ${e.toString().split('\n')[0]}"),
                backgroundColor: Colors.redAccent,
              ),
            );
          }
        } finally {
          if (mounted) {
            setState(() => _isLoading = false);
          }
        }
      }

      @override
      void dispose() {
        _emailController.dispose();
        _passwordController.dispose();
        super.dispose();
      }

      @override
      Widget build(BuildContext context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isNarrowScreen = screenWidth < 600;
        final formMaxWidth = isNarrowScreen ? double.infinity : 420.0;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade700,
                  Colors.indigo.shade800,
                  Colors.deepPurple.shade900,
                ],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isNarrowScreen ? 24 : 40,
                      vertical: 20,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: formMaxWidth),
                      child: Card(
                        elevation: 12,
                        shadowColor: Colors.black45,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                // Icon / Title
                                const Icon(
                                  Icons.lock_outline_rounded,
                                  size: 64,
                                  color: Colors.indigo,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  "Welcome Back",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Login to continue managing your tasks",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey.shade700,
                                  ),
                                  textAlign: TextAlign.center,
                                ),

                                const SizedBox(height: 40),

                                // Email
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  decoration: InputDecoration(
                                    labelText: "Email",
                                    prefixIcon: const Icon(Icons.email_outlined),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey.shade50,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter your email";
                                    }
                                    if (!RegExp(r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$').hasMatch(value)) {
                                      return "Enter a valid email";
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 20),

                                // Password
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  textInputAction: TextInputAction.done,
                                  decoration: InputDecoration(
                                    labelText: "Password",
                                    prefixIcon: const Icon(Icons.lock_outline),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                      ),
                                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey.shade50,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter your password";
                                    }
                                    return null;
                                  },
                                ),

                                const SizedBox(height: 32),

                                // Login Button
                                ElevatedButton(
                                  onPressed: _isLoading ? null : _login,
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    backgroundColor: Colors.indigo,
                                    foregroundColor: Colors.white,
                                    elevation: 6,
                                    shadowColor: Colors.indigoAccent.withOpacity(0.4),
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                          height: 20,
                                          width: 20,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2.5,
                                          ),
                                        )
                                      : const Text(
                                          "Sign In",
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),

                                const SizedBox(height: 24),

                                // Google Sign In
                                OutlinedButton.icon(
                                  onPressed: _isLoading ? null : _googleSignIn,
                                  icon: Image.asset('assets/images/google.png', height: 24),
                                  label: const Text(
                                    "Continue with Google",
                                    style: TextStyle(
                                      color: Colors.black87,
                                      fontSize: 16,
                                    ),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    side: const BorderSide(color: Colors.grey, width: 1.2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 28),

                                // Signup link
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Don't have an account? ",
                                      style: TextStyle(color: Colors.grey.shade700),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(builder: (_) => const SignupPage()),
                                        );
                                      },
                                      child: const Text(
                                        "Sign Up",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.indigo,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }