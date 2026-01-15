import VotingService from "../../../service/VotingService.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";
import {Button, Form, FormControl, FormGroup, FormLabel} from "react-bootstrap";

const ExecuteProposal = () => {

    const {wallet} = useContext(AtlantContext)

    const handleSubmit = async(e) => {
        try{
            e.preventDefault();
            const proposalId = e.target[0].value;
            const amountValue = e.target[0].value;

            await VotingService.executeProposal(proposalId,amountValue, wallet);

            alert("предложение успешно выполнено")
        } catch {
            alert("error")
        }
    }

    return (
        <div className="container">
            <Form onSubmit={handleSubmit}>
                <h2>  отмена предложения </h2>
                <FormGroup>
                    <FormLabel column={1} > укажите айди предложения </FormLabel>
                    <FormControl placeholder="71749647191944761339300217430205482380048958010845701241377807579093974684645" type="number" min="1" />
                </FormGroup>
                <FormGroup>
                    <FormLabel column={1} > средства для исполнения голосования </FormLabel>
                    <FormControl placeholder="0" type="number" min="0" />
                </FormGroup>

                <Button className="container" type="submit"> выполнить </Button>

            </Form>

        </div>
    )
}

export default ExecuteProposal;