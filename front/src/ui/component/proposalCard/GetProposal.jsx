import {FormLabel} from "react-bootstrap";
import VotingService from "../../../service/VotingService.jsx";
import {useEffect, useState} from "react";

const GetProposal = ({proposalId}) => {

    const [proposal, setProposal] = useState({proposer: "", targets: "", values: 0, description: "",voteEnd: 0, quorumType: 0, proposalType: 0, proposalStatus: 0});

    useEffect(() => {
        (async () => {
            const info = await VotingService.getProposals(proposalId);
            setProposal(info);
        })()
    },[proposalId])

    return (
        <div>
            <h2> информация о голосовании </h2>
            <FormLabel column={1}> айди голосования - {proposalId?.toString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> создатель голосования - {proposal.proposer?.toString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> адрес - {proposal.targets?.toString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> количество - {proposal.values?.toString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> описание - {proposal.description?.toString() || 0}  </FormLabel>
            <hr/>

            <FormLabel column={1}> время окончания голосования - {new Date(Number(proposal.voteEnd))?.toLocaleString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> тип кворума - {proposal.quorumType?.toString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> тип голосования - {proposal.proposalType?.toString() || 0} </FormLabel>
            <hr/>

            <FormLabel column={1}> статус голосования - {proposal.proposalStatus?.toString() || 0} </FormLabel>
            <hr/>
        </div>
    )
}

export default GetProposal;