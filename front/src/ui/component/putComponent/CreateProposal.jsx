import VotingService from "../../../service/VotingService.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";
import {Button, Form, FormControl, FormGroup, FormLabel} from "react-bootstrap";

const CreateProposal = () => {

    const {wallet} = useContext(AtlantContext)

    const handleSubmit = async(e) => {
        try{
            e.preventDefault();
            const delay = e.target[0].value;
            const period = e.target[1].value;
            const targets = e.target[2].value;
            const values = e.target[3].value;
            const description = e.target[4].value;
            const quorumType = e.target[5].value;
            const proposalType = e.target[6].value;

            await VotingService.createProposal (delay, period, targets, values, description, quorumType, proposalType, wallet);

            alert("вы создали предложение")
        } catch {
            alert("error")
        }
    }

    return (
        <div className="container">
            <Form onSubmit={handleSubmit}>
                <h2> создание предложения </h2>

                <FormGroup>
                    <FormLabel column={1} > задержка перед голосованием </FormLabel>
                    <FormControl placeholder="в секундах" type="number" min="1" />
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} > длительность голосования </FormLabel>
                    <FormControl placeholder="время в секундах" type="number" min="1"/>
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} > адрес куда инвестириуте или участника дао </FormLabel>
                    <FormControl placeholder="0xbbc2f03947fd2bd3d5c3eabe630314420c7cd23c" type="text" />
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} > количество инвестиций или управление силой токена  </FormLabel>
                    <FormControl placeholder="5000" type="number" min="1"/>
                </FormGroup>


                <FormGroup>
                    <FormLabel column={1} > описание </FormLabel>
                    <FormControl placeholder="exalo exalo" type="text" />
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} > тип коврума </FormLabel>
                    <FormControl as="select">
                        <option value="0">простое большитнство</option>
                        <option value="1">супер большинство </option>
                        <option value="2"> взвешенное </option>
                    </FormControl>
                </FormGroup>

                <FormGroup>
                    <FormLabel column={1} > тип голосования </FormLabel>
                    <FormControl as="select">
                        <option value="0">A</option>
                        <option value="1">B</option>
                        <option value="2">C</option>
                        <option value="3">D</option>
                        <option value="4">E</option>
                        <option value="5">F</option>
                    </FormControl>
                </FormGroup>


                <Button className="container" type="submit"> создать </Button>

            </Form>

        </div>
    )
}

export default CreateProposal;