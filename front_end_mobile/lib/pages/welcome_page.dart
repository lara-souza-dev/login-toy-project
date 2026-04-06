import 'package:flutter/material.dart';
import 'package:front_end_mobile/graphql/queries.dart';
import 'package:front_end_mobile/widgets/page_layout.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class WelcomePage extends StatefulWidget{
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();

}

class _WelcomePageState extends State<WelcomePage> {
  String name = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final email = ModalRoute.of(context)!.settings.arguments as String;

    fetchName(email);
  }

  Future<void> fetchName(String email) async {
    final client = GraphQLProvider.of(context).value;

    final result = await client.query(
      QueryOptions(document: gql(getUserByEmailQuery), variables: {'email': email})
    );

    setState(() {
      name = result.data?['userByEmail']?['name'] ?? '';
    });
  }


  @override
  Widget build(BuildContext context) {
    return PageLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/logo.png', height: 80),
          SizedBox(height: 40),
          Text(
            'Bem vindo(a), $name',
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 40,),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFA0A0A0),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              minimumSize: Size(100, 60)
            ), 
            child: Text("Sair")
          )
        ],
      ),
    );
  }
}