import {useContext} from "react";
import {AtlantContext} from "../../core/context/Context.jsx";
import {Button} from "react-bootstrap";
import GetUserInfo from "../component/getComponent/GetUserInfo.jsx";
import Header from "../component/Header.jsx";
import GetDelegation from "../component/getComponent/GetDelegation.jsx";

const UserPages = () => {

    const {wallet, login} = useContext(AtlantContext);



    return (
        <div>
            <Header />
            {
                wallet === ""  ?
                    <Button onClick={login} className="container"> авторизуйтесь </Button> :
                    <>
                    <GetDelegation/>
                        <GetUserInfo/>
                    </>

            }
        </div>
    )
}
export default UserPages;