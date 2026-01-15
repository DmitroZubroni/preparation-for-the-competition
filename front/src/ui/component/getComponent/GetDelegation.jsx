import VotingService from "../../../service/VotingService.jsx";
import {useContext, useEffect, useState} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";

const GetDelegation = () => {

    const [delegation, setDelegation] = useState({delegations: []});
    const {wallet} = useContext(AtlantContext);

    useEffect(() => {
        (async () => {
            const info = await VotingService.getDelegation(wallet)
            setDelegation(info)
        }) ()
    }, [wallet])

    return (
        <div className="container">
            <h2> ваши делегации </h2>
            {
                delegation.length > 0 ?
                    (
                        delegation.map((item, index) => {
                                <p key={index}> {item} </p>
                            })
                    ) :
                    <>
                    <h2 className="container"> вы ещё не делегировали </h2>
                    </>
            }

        </div>
    )
}
export default GetDelegation;