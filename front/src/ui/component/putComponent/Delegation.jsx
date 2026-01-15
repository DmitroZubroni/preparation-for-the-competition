import VotingService from "../../../service/VotingService.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";
import {Button, Form, FormCheck, FormControl, FormGroup, FormLabel} from "react-bootstrap";

const Delegation = () => {

    const {wallet} = useContext(AtlantContext)

    const handleSubmit = async(e) => {
        try{
            e.preventDefault();
            const proposalId = e.target[0].value;
            const support = e.target[1].checked;
            const amount = e.target[2].value;

            await VotingService.delegate(proposalId,  support, amount, wallet)
            alert("вы делегировали ")
        } catch {
            alert("error")
        }
    }

    return (
        <div className="container">
            <Form onSubmit={handleSubmit}>
                <h2> проголосуйте </h2>

                <FormGroup>
                    <FormLabel column={1} > укажите айди голосования </FormLabel>
                    <FormControl placeholder="43542823679649612031286263153934874950178748880807188216114992594961354855660" type="number" min="1" />
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} >вы голосуете за ?</FormLabel>
                    <FormCheck/>
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} > каким количеством токенов вы  голосоуете ? </FormLabel>
                    <FormControl placeholder="100" type="number" min="1" />
                </FormGroup>

                <Button className="container" type="submit"> проголосвать </Button>

            </Form>

        </div>
    )
}

export default Delegation;