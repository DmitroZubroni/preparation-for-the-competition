import VotingService from "../../../service/VotingService.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context/Context.jsx";
import {Button, Form, FormControl, FormGroup, FormLabel} from "react-bootstrap";

const BuyRTK = () => {

    const {wallet} = useContext(AtlantContext)

    const handleSubmit = async(e) => {
        try{
            e.preventDefault();
            const amount = e.target[0].value;
            const valueAmount = amount * 10 ** 12;
            await VotingService.buyRTK(amount, valueAmount, wallet);

            alert("токен успешно куплен")
        } catch {
            alert("error")
        }
    }

    return (
        <div className="container">
            <Form onSubmit={handleSubmit}>

                <h2> покупка ртк токена</h2>

                <FormGroup>
                    <FormLabel column={1} > сколько хотите купить ? </FormLabel>
                    <FormControl placeholder="100" type="number" min="1" />
                </FormGroup>

                <Button className="container" type="submit"> купить </Button>

            </Form>

        </div>
    )
}

export default BuyRTK;