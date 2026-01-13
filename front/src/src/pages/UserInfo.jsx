import Header from "../component/Header.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../core/context.jsx";
import {Button} from "react-bootstrap";
import GetPerson from "../component/Get/GetPerson.jsx";
import BuyRTK from "../component/Function/buyRTK.jsx";

const UserInfo = () => {

    const {wallet, login}  = useContext(AtlantContext)

    return (
        <div>
            <Header />
            <p> dfgdsgdsg </p>

            {
                wallet === "" ?
                    <>
                        <Button className="container" onClick={login}> авторизоваться </Button>
                    </> :
                    <>
                        <GetPerson/>
                        <BuyRTK/>
                    </>
            }
        </div>
    )
}

export default UserInfo;