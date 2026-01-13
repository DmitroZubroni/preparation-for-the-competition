import {useContext} from "react";
import {AtlantContext} from "../../core/context.jsx";
import {Link} from "react-router-dom";

const Header = () => {

    const {wallet, logout} = useContext(AtlantContext)

    return (
        <div className="navbar" style={{color:'white', backgroundColor:'#968ac8'}}>
            <h2> профессионалы 2025</h2>
            {
                wallet === "" ?
                    <>
                        <Link to="/" className="btn" style={{color: "white"}}> регистрация</Link>
                        <Link to="/execute" className="btn" style={{color: "white"}}> журнал голосований</Link>
                    </> :
                    <>
                        <Link to="/" className="btn" style={{color: "white"}}> личный кабинет</Link>
                        <Link to="/" className="btn" style={{color: "white"}} onClick={logout}> выйти </Link>
                        <Link to="/func" className="btn" style={{color: "white"}}> голосование </Link>
                        <Link to="/proposal" className="btn" style={{color: "white"}}> голосования </Link>
                        <Link to="/execute" className="btn" style={{color: "white"}}> журнал голосований</Link>
                    </>
            }

        </div>
    )
}
export default Header;