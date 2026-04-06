import 'package:flutter/material.dart';
import 'package:front_end_mobile/graphql/mutations.dart';
import 'package:front_end_mobile/widgets/page_layout.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class LoginPage extends StatefulWidget{
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

  class _LoginPageState extends State<LoginPage> {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    String erro = '';

    Future<void> handleLogin() async {
      final client = GraphQLProvider.of(context).value;

      final result = await client.mutate(
        MutationOptions(
          document: gql(loginMutation),
          variables: {
            'email': emailController.text,
            'password': passwordController.text,
          },
        ),
      );

      if(result.data?['login'] == true){
        Navigator.pushNamedAndRemoveUntil(context, '/welcome', (route)=>false, arguments: emailController.text,);
      }else{
        setState(() => erro = 'Usuário ou senha incorretos. Tente novamente.');
      }
    }
  
  @override
  void initState() {
    super.initState();
    emailController.addListener(() => setState(() => erro = ''));
    passwordController.addListener(() => setState(() => erro = ''));
  }
  

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      child: SizedBox(
              width: 230,
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/logo.png', height: 80),
                  SizedBox(height: 40),
                  Text('Usuário (e-mail)'),
                  SizedBox(height: 5),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFE0E0E0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text('Senha'),
                  SizedBox(height: 5),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFE0E0E0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  if(erro.isNotEmpty)
                    Text(
                      erro, 
                      style: TextStyle(color: Color(0xFFB40404), fontWeight: FontWeight.normal, fontSize: 14 ),
                    ),
                    SizedBox(height: 15,),
                  ElevatedButton(
                    onPressed: () {
                      handleLogin();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF7E4E93),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50)
                      ),
                      minimumSize: Size(230, 60)
                    ), 
                    child: Text("Entrar")
                  ),
                  SizedBox(height: 15,),
                  TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: Colors.grey),
                    label: Text('Voltar', style: TextStyle(color: Colors.grey)),
                  )
                ],
              ),
      ) 
    );
  }
}