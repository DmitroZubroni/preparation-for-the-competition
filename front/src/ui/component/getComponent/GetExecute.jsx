import VotingService from "../../../service/VotingService.jsx";
import {useContext, useEffect, useState} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";

const GetExecute = () => {

    const [execute, setExecute] = useState({delegations: []});
    const {wallet} = useContext(AtlantContext);

    useEffect(() => {
        (async () => {
            const info = await VotingService.getExecuteProposalIds()
            setExecute(info)
        }) ()
    }, [wallet])

    return (
        <div className="container">
            <h2> журнал принятых предложений </h2>
            {
                execute.length > 0 ?
                    (
                        execute.map((item, index) => {
                                <p key={index}> {item} </p>
                            })
                    ) :
                    <h2> не было еще принятых предложений </h2>
            }

        </div>
    )
}
export default GetExecute;