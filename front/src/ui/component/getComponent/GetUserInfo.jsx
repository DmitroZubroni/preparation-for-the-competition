import {FormLabel} from "react-bootstrap";
import {useContext, } from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";

const GetUserInfo = () => {

    const {person} = useContext(AtlantContext)


    return (
        <div className="container">

            <FormLabel column={1}> вы участник дао ? - { person.isDAO?.toString() || false } </FormLabel>
            <hr/>

            <FormLabel column={1}> баланс профи - { person.profiBalance?.toString() || "disconect" }</FormLabel>
            <hr/>

            <FormLabel column={1}> баланс ртк - { person.rtkBalance?.toString() || "disconect" } </FormLabel>

        </div>
    )
}

export default GetUserInfo;