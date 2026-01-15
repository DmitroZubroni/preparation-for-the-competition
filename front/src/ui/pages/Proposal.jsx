import VotingService from "../../service/VotingService.jsx";
import {useEffect, useState} from "react";
import ProposalCard from "../component/proposalCard/ProposalCard.jsx";
import Header from "../component/Header.jsx";

const Proposal = () => {

    const [proposals, setProposals] = useState([]);

    useEffect(() => {
        (async () => {
            const info = await VotingService.getProposalIds()
            console.log(info)
            setProposals(info);
        })()
    },[])


    return (
        <div>
            <Header />
            {proposals.length === 0 ?

               <>
                    <h2 className="container"> еще не было создано голосований </h2>
                </>:   (
                    proposals.map((proposal, index) => (
                        <>
                            <ProposalCard key={index} proposalId={proposal}/>
                            <hr/>
                        </>

                    ))
                )
            }
        </div>
    )
}
export default Proposal;