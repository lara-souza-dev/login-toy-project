import logo from "../assets/logo.png"
import { Link } from "react-router-dom"


function Home() {
    return(
        
        <div className="container">
            <img src={logo} alt="Logo Ecosol" />
            <Link to={"/login"}><button className="login">Login</button></Link>
            <Link to={"/signup"}><button className="signup">Cadastro</button></Link>
        </div>
        
    )
}

export default Home;