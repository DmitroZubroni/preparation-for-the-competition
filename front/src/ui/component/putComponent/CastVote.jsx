import VotingService from "../../../service/VotingService.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";
import {Button, Form, FormCheck, FormControl, FormGroup, FormLabel} from "react-bootstrap";

const CastVote = () => {

    const {wallet} = useContext(AtlantContext)

    const handleSubmit = async(e) => {
        try{
            e.preventDefault();
            const proposalId = e.target[0].value;
            const support = e.target[1].checked;
            const amount = e.target[2].value;

            await VotingService.castVote(proposalId,  support, amount, wallet)
            alert("вы прогосовали ")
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
                    <FormControl placeholder="40207880792010926161652357469141078441401011365216205022864793611328394315136" type="number" min="1" />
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

export default CastVote;