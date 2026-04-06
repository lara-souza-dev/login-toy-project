const String getUserByEmailQuery = '''
  query UserByEmail(\$email: String!){
    userByEmail(email: \$email){
      name
    }
  }
''';