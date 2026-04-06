const String loginMutation = '''
  mutation Login(\$email: String!, \$password: String!) {
    login(input: {email: \$email, password: \$password})
  }
 ''';

 const String createUserMutation = '''
  mutation CreateUser(\$name: String!, \$email: String!, \$password: String!){
    createUser(input: {name: \$name, email: \$email, password: \$password}){
    id
    }
  }
''';