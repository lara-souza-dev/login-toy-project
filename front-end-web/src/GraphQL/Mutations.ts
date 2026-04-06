import { gql } from "@apollo/client";

export const CREATE_USER = gql`
    mutation createUser($email: String!, $name: String!, $password: String!) {
        createUser(input: {email: $email, name: $name, password: $password}) {
            id
        }
    }
`

export const LOGIN = gql`
    mutation login($email: String!, $password: String!){
        login(input: {email: $email, password: $password})
    }
`