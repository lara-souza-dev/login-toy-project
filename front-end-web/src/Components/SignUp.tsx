import { useState } from "react"
import logo from "../assets/logo.png"
import GoBackButton from "./GoBackButton"
import { useMutation } from "@apollo/client"
import { CREATE_USER } from '../GraphQL/Mutations'

function SignUp(){
    const [name, setName] = useState('')
    const [email, setEmail] = useState('')
    const [password, setPassword] = useState('')
    const [error, setError] = useState('')
    const [success, setSuccess] = useState('')

    const [signUp] = useMutation(CREATE_USER)

    const handleSignUp = async () => {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

        if(!emailRegex.test(email)) {
            setError('Por favor, insira um email válido.')
            return
        }

        try {
            const { data } = await signUp({
            variables: { name, email, password }
            })

            if(data?.createUser) {
                setSuccess('Cadastro realizado com sucesso!');
                setEmail('');
                setName('');
                setPassword('');
            } else {
                setError('Erro ao cadastrar. Tente novamente.')
            }
        } catch{
            setError('Erro ao cadastrar. Tente novamente.')
        }
    }

    return(
        <div className="container">
            <img src={logo} alt="Logo Ecosol" />
            <div className="campo">
                <label htmlFor="nome" className="textsignup">Nome</label>
                <input type="text" id="nome" required value={name} onChange={(e) => {setName(e.target.value); setError('')}}/>
            </div>
            <div className="campo">
                <label htmlFor="email" className="textsignup">E-mail</label>
                <input type="email" name="email" id="email" required value={email} onChange={(e) => {setEmail(e.target.value); setError('')}}/>
            </div>
            <div className="campo">
                <label htmlFor="senha" className="textsignup">Senha</label>
                <input type="text" id="senha" required value={password} onChange={(e) => {setPassword(e.target.value); setError('')}}/>
            </div>
            {error && <p className="error">{error}</p>}
            {success && <p className="success">{success}</p>}
            <button className="signup" onClick={handleSignUp}>Cadastrar</button>
            <GoBackButton/>
        </div>
    )
}

export default SignUp