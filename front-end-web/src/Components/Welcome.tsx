import logo from "../assets/logo.png"
import { Link } from "react-router-dom"
import { useQuery } from '@apollo/client'
import { useLocation } from 'react-router-dom'
import { GET_USER_BY_EMAIL } from '../GraphQL/Queries'

function Welcome(){
    const location = useLocation();
    const {email} = location.state;

    const {data} = useQuery(GET_USER_BY_EMAIL, {variables: {email}})

    return(
        <div className="container">
            <img src={logo} alt="Logo Ecosol" />
            <h1>Bem vindo(a), {data?.userByEmail?.name}!</h1>
            <Link to={"/"}><button className="logout">Sair</button></Link>
        </div>
    )
}

export default Welcome