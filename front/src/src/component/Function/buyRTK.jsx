import {Button, Form, FormControl, FormGroup} from "react-bootstrap";
import VotingServise from "../../../servise/VotingServise.jsx";
import {useContext} from "react";
import {AtlantContext} from "../../../core/context.jsx";

const BuyRTK = () => {
    const {wallet} = useContext(AtlantContext)

    const handkeSubmit = async (e) => {
        try {
             e.preventDefault()
            const amount = e.target[0].value
            const valueAmount = amount * 10 ** 6;
             await VotingServise.buyRTK({amount, valueAmount, wallet})
            alert("токен куплен")
        } catch {
            alert("error")
        }
    }
    return (
        <div className="container">

            <h2> покупка ртк</h2>

            <Form onSubmit={handkeSubmit}>
                <FormGroup>
                    <p2> количество токенов которое хотите купить</p2>
                    <FormControl placeholder="100" />
                </FormGroup>

                <Button type="submit" className="container"> купить</Button>
            </Form>

        </div>
    )
}
export default BuyRTK;