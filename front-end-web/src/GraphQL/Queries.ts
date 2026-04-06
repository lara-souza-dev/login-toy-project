import { gql } from "@apollo/client";

export const GET_USER = gql`
    query {
        users{
            id
            email
        }
    }
`

export const GET_USER_BY_EMAIL = gql`
  query UserByEmail($email: String!) {
    userByEmail(email: $email) {
      name
    }
  }
`