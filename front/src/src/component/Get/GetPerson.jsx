import {useContext, useEffect, useState} from "react";
import {AtlantContext} from "../../../core/context.jsx";
import VotingServise from "../../../servise/VotingServise.jsx";
import {FormLabel} from "react-bootstrap";

const GetPerson = () => {

    const {wallet} = useContext(AtlantContext)
    const [person, setPerson] = useState({isDao: false, profiBalance:0, rtkBalance:0})

    useEffect(() => {
        (async () => {
            const  info = await VotingServise.getPerson(wallet)
            setPerson(info)
        })
    })
        return (
            <div className="container">
                <h2> информация о пользователе </h2>
                <FormLabel column={1}> вы участник дао ? - {person.isDao?.toString() || ""}</FormLabel>
                <hr/>
                <FormLabel column={1}>баланс профи - {person.profiBalance?.toString() || ""}</FormLabel>
                <hr/>
                <FormLabel column={1}>баланс ртк - {person.rtkBalance?.toString() || ""}</FormLabel>
            </div>
        )

}
export default GetPerson;