import { useState } from "react"
import logo from "../assets/logo.png"
import GoBackButton from "./GoBackButton"
import { useMutation } from "@apollo/client"
import { LOGIN } from "../GraphQL/Mutations"
import { useNavigate } from "react-router-dom"

function Login(){
    const [email, setEmail] = useState('')
    const [password, setPassword] = useState('')
    const [error, setError] = useState('')

    const [login] = useMutation(LOGIN)
    const navigate = useNavigate()
    
    const handleLogin = async () => {
        try{
            const {data} = await login({
                variables: {email, password}
            })

            if(data?.login){
                navigate('/welcome', { state: { email } })
            }else{
                setError('Usuário ou senha inválidos. Tente novamente.')
            }
        }catch{
            setError('Usuário ou senha inválidos. Tente novamente.')
        }
        
    }

    return (
        <div className="container">
            <img src={logo} alt="Logo Ecosol" />
            <div className="campo">
                <label htmlFor="usuario" className="textlogin">Usuário (e-mail)</label>
                <input type="email" name="Usuário" id="usuario" required 
                onChange={(e) => {
                    setEmail(e.target.value)
                    setError('')
                    }}/>
            </div>
            <div className="campo">
                <label htmlFor="password" className="textlogin">Senha</label>
                <input type="password" name="Senha" id="password" required 
                onChange={(e) => {
                    setPassword(e.target.value) 
                    setError('')
                    }} />
            </div>
            {error && <p className="error">{error}</p>}
            <button className="login" onClick={handleLogin}>Entrar</button>
            <GoBackButton/>
        </div>
    )
}

export default Login