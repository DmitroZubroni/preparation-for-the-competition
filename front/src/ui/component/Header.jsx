import {useContext} from "react";
import {AtlantContext} from "../../core/context/Context.jsx";
import {Link} from "react-router-dom";

const Header = () => {

    const{logout, wallet} = useContext(AtlantContext)

    return (
        <div className="navbar" style={{background: "#734bef"}}>
            {
                wallet === "" ?
                    <>
                        <Link to="/" className="btn" style={{color:"white"}}>авторизоватьс</Link>
                        <Link to="/execute" className="btn" style={{color:"white"}}>журнал принятых решений</Link>
                    </> :
                    <>
                        <Link to="/" className="btn" style={{color:"white"}}> личный кабинет </Link>
                        <Link to="/" className="btn" style={{color:"white"}} onClick={logout}> выйти </Link>
                        <Link to="/proposals" className="btn" style={{color:"white"}}> голосования </Link>
                        <Link to="/voting" className="btn" style={{color:"white"}}> голосование </Link>
                        <Link to="/execute" className="btn" style={{color:"white"}}> уже приняли </Link>
                    </>
            }
        </div>
    )
}
export default Header;