import {Web3} from "web3";
import abi from "./abi.json"

    class VotingServise {

        web3 = new Web3(window.ethereum)
        contractAddress = "0x4FbFEbdCe00BDeBC03331aadcBa6CDEdD5e5b657"
        contract = new this.web3.eth.Contract(abi, this.contractAddress)

        async buyRTK(amount, valueAmount, wallet) {
            await this.contract.methods.buyRTK(amount).send({from: wallet, value: valueAmount})
        }

        async getPerson(wallet) {
            return await this.contract.methods.getPerson().call({from: wallet})
        }
    }
export default new VotingServise();
