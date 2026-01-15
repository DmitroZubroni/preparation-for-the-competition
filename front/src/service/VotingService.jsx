import {Web3} from "web3";
import abi from "./abi.json"

class VotingService {

    web3 = new Web3(window.ethereum)
    contractAddress = "0xcE41964964a19C65a51f1e34E0fab62908e31eE7"
    contract = new this.web3.eth.Contract(abi, this.contractAddress)

    async buyRTK(amount, valueAmount, wallet) {
        await this.contract.methods.buyRTK(amount).send({from: wallet, value: valueAmount})
    }

    async createProposal( delay, period, targets, values, description, quorumType, proposalType, wallet) {
        await this.contract.methods.createProposal(delay, period, targets, values, description, quorumType, proposalType).send({from: wallet})
    }

    async castVote(proposalId,  support, amount, wallet) {
        await this.contract.methods.castVote(proposalId,  support, amount).send({from: wallet})
    }

    async delegate(proposalId,  support, amount, wallet) {
        await this.contract.methods.delegate(proposalId,  support, amount).send({from: wallet})
    }

    async cancelProposal(proposalId, wallet) {
        await this.contract.methods.cancelProposal(proposalId).send({from: wallet})
    }

    async executeProposal(proposalId, amountValue, wallet) {
        await this.contract.methods.executeProposal(proposalId).send({from: wallet, value: amountValue})
    }

    //------------------------------------------------------------------------------------------------------------------
    async getUserInfo(wallet) {
        return await this.contract.methods.getUserInfo().call({from: wallet})
    }

    async getProposalIds() {
        return await this.contract.methods.getProposalIds().call()
    }

    async getExecuteProposalIds() {
        return await this.contract.methods.getExecuteProposalIds().call()
    }

    async getProposals(proposalId) {
        return await this.contract.methods.getProposals(proposalId).call()
    }

    async getVotes(proposalId) {
        return await this.contract.methods.getVotes(proposalId).call()
    }

    async getDelegation(wallet) {
        return await this.contract.methods.getDelegation().call({from: wallet})
    }
}

export default new VotingService();