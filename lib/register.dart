import 'package:final_project_bncc/login.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_bloc.dart';

class RegisterPage extends StatefulWidget{
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>{
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmpassController = TextEditingController();

  @override
  void dispose(){
    _idController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmpassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("REGISTER",
          style: GoogleFonts.merriweather(
            textStyle: const TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state){

          if(state is AuthAuthenticated){
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Register Success"),
              ),
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.read<AuthBloc>().add(LogoutEvent());
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
            }
            );
          }
          else if(state is AuthError){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
              ),
            );
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            return Stack(
              children: [
                Center(
                child: SingleChildScrollView( 
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: _idController,
                            decoration: const InputDecoration(
                              labelText: "Id Bimbel",
                              border: OutlineInputBorder(),
                            ),
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return "Id cannot be empty";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _emailController,
                            decoration: const InputDecoration(
                              labelText: "email",
                              border: OutlineInputBorder(),
                            ),
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return "email cannot be empty";
                              }
                              if(!value.contains("@") || !value.endsWith(".com")){
                                return "email must contain @ and end with .com";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16,),

                          TextFormField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: "name",
                              border: OutlineInputBorder(),
                            ),
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return "name cannot be empty";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16,),

                          TextFormField(
                            controller: _passwordController,
                            decoration: const InputDecoration(
                              labelText: "password",
                              border: OutlineInputBorder(),
                            ),
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return "password cannot be empty";
                              }
                              if(value.length < 8){
                                return "password must at least contains 8 characters";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16,),

                          TextFormField(
                            controller: _confirmpassController,
                            decoration: const InputDecoration(
                              labelText: "confirm password",
                              border: OutlineInputBorder(),
                            ),
                            obscureText: true,
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return "confirm password cannot be empty";
                              }
                              if(value != _passwordController.text){
                                return "password do not match";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24,),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom( 
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                              shape: RoundedRectangleBorder( 
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: (){
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                    RegisterEvent(
                                    _emailController.text,
                                    _passwordController.text,
                                  ),
                                );
                              }
                            },
                        child: const Text("Register"),
                      ),
                        TextButton(
                        onPressed: (){
                          
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage(),
                          ),
                        );
                        },
                        child: const Text("Login",
                          style: TextStyle(color: Colors.black),
                        ),
                        ),
                        const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                  ),
                  if (state is AuthLoading)
                    const Center(child: CircularProgressIndicator()
                  ),
                ],
              );
            },
          ),
        ),
      );
    }
  }