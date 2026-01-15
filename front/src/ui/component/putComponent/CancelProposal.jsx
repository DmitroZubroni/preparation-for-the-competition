import VotingService from "../../../service/VotingService.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";
import {Button, Form, FormControl, FormGroup, FormLabel} from "react-bootstrap";

const CancelProposal = () => {

    const {wallet} = useContext(AtlantContext)

    const handleSubmit = async(e) => {
        try{
            e.preventDefault();
            const proposalId = e.target[0].value;

            await VotingService.cancelProposal(proposalId, wallet);

            alert("предложение успешно отменено")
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

                <Button className="container" type="submit"> отменить </Button>

            </Form>

        </div>
    )
}

export default CancelProposal;