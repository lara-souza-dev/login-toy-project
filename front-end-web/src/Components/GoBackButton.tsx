import { GoArrowLeft } from "react-icons/go";
import { Link } from "react-router-dom"

function GoBackButton(){
    return <Link to={"/"} style={{ alignSelf: 'flex-start' }}><button className="back"><GoArrowLeft/><p>Voltar</p></button></Link>
}

export default GoBackButton