import 'package:flutter/material.dart';
import 'package:front_end_mobile/graphql/mutations.dart';
import 'package:front_end_mobile/widgets/page_layout.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class SignUpPage extends StatefulWidget{
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

  class _SignUpPageState extends State<SignUpPage> {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    String erro = '';
    String sucesso = '';

    Future<void> handleSignUp() async {
      final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  
      if(!emailRegex.hasMatch(emailController.text)) {
        setState(() => erro = 'E-mail inválido.');
        return;
      }

      final client = GraphQLProvider.of(context).value;

      final result = await client.mutate(
        MutationOptions(
          document: gql(createUserMutation),
          variables: {
            'name': nameController.text,
            'email': emailController.text,
            'password': passwordController.text,
          },
          ),
      );

      if(result.data?['createUser'] != null){
        setState(()=> sucesso = 'Usuário cadastrado com sucesso');
      }else{
        setState(()=> erro = 'Endereço de e-mail inválido.');
      }
    }

    @override
    void initState() {
      super.initState();
      nameController.addListener(() => setState(() {
        erro = '';
        sucesso = '';
      }));
      emailController.addListener(() => setState(() {
        erro = '';
        sucesso = '';
      }));
      passwordController.addListener(() => setState(() {
        erro = '';
        sucesso = '';
      }));
    }
  

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      child: SizedBox(
        width: 230,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/logo.png', height: 80),
                  SizedBox(height: 40),
                  Text('Nome'),
                  SizedBox(height: 5),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFE0E0E0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      )
                    ),
                  ),
                  SizedBox(height: 15),
                  Text('E-mail'),
                  SizedBox(height: 5),
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFE0E0E0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      )
                    ),
                  ),
                  SizedBox(height: 15),
                  Text('Senha'),
                  SizedBox(height: 5),
                  TextField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFE0E0E0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      )
                    ),
                  ),
                  SizedBox(height: 40),
                  if(sucesso.isNotEmpty)
                    Text(
                      sucesso, 
                      style: TextStyle(color: Color(0xFF056A00), fontWeight: FontWeight.normal, fontSize: 14 ),
                    ),
                  if(erro.isNotEmpty)
                    Text(
                      erro, 
                      style: TextStyle(color: Color(0xFFB40404), fontWeight: FontWeight.normal, fontSize: 14 ),
                    ),
                    SizedBox(height: 15,),
                  ElevatedButton(
                    onPressed: () {
                      handleSignUp();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF009DAF),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      minimumSize: Size(230, 60)
                    ), 
                    child: Text("Cadastrar")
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