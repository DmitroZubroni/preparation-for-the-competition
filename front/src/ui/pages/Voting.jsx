import CreateProposal from "../component/putComponent/CreateProposal.jsx";
import CastVote from "../component/putComponent/CastVote.jsx";
import CancelProposal from "../component/putComponent/CancelProposal.jsx";
import ExecutePages from "./ExecutePages.jsx";
import BuyRTK from "../component/putComponent/BuyRTK.jsx";
import Header from "../component/Header.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../core/context/Context.jsx";
import ExecuteProposal from "../component/putComponent/ExecuteProposal.jsx";
import Delegation from "../component/putComponent/Delegation.jsx";

const Voting = () => {

    const {person} = useContext(AtlantContext)

    return (
        <div>
            <Header />
            {
                person.isDAO === false ?
                    <>
                        <BuyRTK/>
                        <Delegation/>
                    </>
                 :
                    <>
                        <CreateProposal/>
                        <CastVote/>
                        <CancelProposal/>
                        <ExecuteProposal/>
                    </>
            }



        </div>
    )
}
export default Voting;