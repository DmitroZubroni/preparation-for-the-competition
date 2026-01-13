// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {ProfiCoin, RTKCoin} from "./Tokens.sol";
import {Governor, GovernorVotes, GovernorCountingSimple, GovernorVotesQuorumFraction, IVotes} from "./GovernanceBundle.sol";

contract Voting is Governor, GovernorCountingSimple, GovernorVotesQuorumFraction {


    // выбор типа кворума
    enum QuorumType {
        SuperMajority, SimpleMajority, Weigth
    }

    // выбор типа голосования
    enum ProposalType {
        A, B, C, D, E, F
    }

    // доступные статусы голосования
    enum ProposalStatus {
        NoAcceped, Canceled, Acceped
    }

    //структура голосования
    struct ProposalLib {
        uint256 proposalId; // айди голосования
        address proposer; // создатель голосования
        address payable targets; // адрес связанный с голосованием
        uint256 values; // количество связанное с голосованием
        bytes[] calldatas; // информация о голосовании
        uint256 voteStart; // начало голосования
        uint256 voteEnd; // конец голосования
        string description; // описание
        QuorumType quorumType; // тип кворума
        ProposalType proposalType; // тип голосования 
        ProposalStatus status; //  статус голосования
        uint PrioritetType;  //приоритет
        uint  EventType; //тип эвента
    }

    ProfiCoin profiCoin;
    RTKCoin rtkCoin;

    uint profiPower = 3; // сила профи
    uint del = 2; // делитель силы ртк
    uint rtkPower = profiPower / del; // сила ртк

    uint _delay = 0; // задержка перед голосованием
    uint _period = 12; // длительность голосования

    uint[] proposalIds; // все голосовнаия
    uint[] executeProposals; // выполненные голосования


     // участник дао или нет
    mapping(address => bool) isMember;

    // проголосовал или нет
    mapping(uint => mapping(address => bool)) customHasVoted;

    // каким количеством проголосовал
    mapping(uint => mapping(address => uint)) lockedTokens;

    // куда делдегировал
    mapping(address => uint[]) lockedDelegate;

    // получаем всех проголосовавших
    mapping(uint => address[]) proposalForVotes;

    // получаем структуру предложения
    mapping(uint => ProposalLib) proposalMapping;

    // получаем голоса по предложению
    mapping(uint => ProposalVote) proposalVote;

     constructor(address tom, address ben, address rick, address _profiCoin, address _rtkCoin)
        payable
        Governor("DAO")
        GovernorVotesQuorumFraction(1)
        GovernorVotes(IVotes(_profiCoin))
    {
        profiCoin = ProfiCoin(_profiCoin);
        rtkCoin = RTKCoin(_rtkCoin);

        isMember[tom] = true; // делаем участника членом дао
        isMember[ben] = true;
        isMember[rick] = true;

        rtkCoin.mint(address(this), 20_000_000); // выпускаем ртк токены
    }

    // возвращаем задержку перед голосованием 
    function votingDelay() public view override returns (uint256) {
        return _delay;
    }

    // возвращаем длительность голосования
    function votingPeriod() public view override returns (uint256) {
        return _period;
    }

     // добавление участника в дао
    function addMember(address account) internal {
        isMember[account] = true;
    }

    // удаления участника из дао
    function removeMember(address account) internal {
        isMember[account] = false;
    }

    // изменение силы профи токена
    function setProfiPower(uint amount) internal {
        profiPower = amount;
    }

    // изминение силы ртк токена
    function setRTKPower(uint amount) internal {
        del = amount;
    }

     /*
    покупка ртк токена
    */
    function buyRTK(uint amount) external payable {
        require(msg.value >= amount * rtkCoin.price()); // проверка на то хватает лши пользователю средств
        rtkCoin.transfer(address(this), msg.sender, amount);
    }

    /*
    проверка достижения кворума
    */
    function _quorumReached(uint proposalId) internal view virtual override(Governor, GovernorCountingSimple) returns (bool) {
        ProposalVote storage vote = proposalVote[proposalId];
        uint totalVote = vote.forVotes + vote.againstVotes;
        if (
             // супер большинство 
            proposalMapping[proposalId].quorumType == QuorumType.SuperMajority
        ) {
            return vote.forVotes >= ((totalVote * 2) / 3);
        } else if (
            // простое большинство 
            proposalMapping[proposalId].quorumType == QuorumType.SimpleMajority
        ) {
            return vote.forVotes > totalVote / 2 + 1;
        } else if (
            // взвешенное
            proposalMapping[proposalId].quorumType == QuorumType.Weigth
        ) {
            return vote.forVotes > vote.againstVotes;
        }
    }

     /*
    создание предложения
    */
    function createProposal(
        uint delay,
        uint period,
        address payable targets,
        uint amount,
        string memory description,
        QuorumType quorumType,
        ProposalType proposalType
    ) external {
        address[] memory target = new address[](1);
        uint[] memory value = new uint[](1);
        bytes[] memory calldatas = new bytes[](1);

        if (proposalType == ProposalType.A) { // инвестировнаие
            require(quorumType == QuorumType.Weigth, "no Type Quorum");
            target[0] = targets;
            value[0] = amount;
            calldatas[0] = abi.encodeWithSignature("transfer(uint256)", amount);
        } else if (proposalType == ProposalType.B) { // доинвестирование
            require(quorumType == QuorumType.Weigth, "no Type Quorum");
            target[0] = targets;
            value[0] = amount;
            calldatas[0] = abi.encodeWithSignature("transfer(uint256)", amount);
        } else if (proposalType == ProposalType.C) { // добавление участника в дао
            require(
                quorumType == QuorumType.SimpleMajority ||
                    quorumType == QuorumType.SuperMajority,
                "no Type Quorum"
            );
            target[0] = targets;
            value[0] = 0;
            calldatas[0] = abi.encodeWithSignature(
                "addMember(address)",
                targets
            );
        } else if (proposalType == ProposalType.D) {  //удаление участника из дао
            require(
                quorumType == QuorumType.SimpleMajority ||
                    quorumType == QuorumType.SuperMajority,
                "no Type Quorum"
            );
            target[0] = targets;
            value[0] = 0;
            calldatas[0] = abi.encodeWithSignature(
                "removeMember(address)",
                targets
            );
        } else if (proposalType == ProposalType.E) { // изменение силы профи
            require(
                quorumType == QuorumType.SimpleMajority ||
                    quorumType == QuorumType.SuperMajority,
                "no Type Quorum"
            );
            target[0] = targets;
            value[0] = amount;
            calldatas[0] = abi.encodeWithSignature(
                "setProfiPower(uint256)",
                amount
            );
        } else if (proposalType == ProposalType.F) { // изменениек силы ртк
            require(
                quorumType == QuorumType.SimpleMajority ||
                    quorumType == QuorumType.SuperMajority,
                "no Type Quorum"
            );
            target[0] = targets;
            value[0] = amount;
            calldatas[0] = abi.encodeWithSignature(
                "setRTKPower(uint256)",
                amount
            );
        }

        uint ID = super.propose(target, value, calldatas, description);
        proposalIds.push(ID);

        proposalMapping[ID] = ProposalLib({
            proposalId: ID,
            proposer: msg.sender,
            targets: targets,
            values: amount,
            calldatas: calldatas,
            voteStart: block.timestamp + delay,
            voteEnd: block.timestamp + delay + period,
            description: description,
            quorumType: quorumType,
            proposalType: proposalType,
            status: ProposalStatus.NoAcceped,
            PrioritetType: 1,
            EventType: 1
        });
    }

    /*
    голосование
    */
    function castVote(uint proposalId, uint amount, bool support) external {
        require(isMember[msg.sender] == true, "no dao");
        require(customHasVoted[proposalId][msg.sender] == false, "no again voted");

        ProposalVote storage vote = proposalVote[proposalId];

        if (support == true) {
            vote.forVotes += amount * profiPower;
        } else {
            vote.againstVotes += amount * profiPower;
        }
        profiCoin.transfer(msg.sender, address(this), amount);
        customHasVoted[proposalId][msg.sender] = true;
        lockedTokens[proposalId][msg.sender] = amount;
        proposalForVotes[proposalId].push(msg.sender);
    }

    /*
    делегирование
    */
    function delegate(uint proposalId, uint amount, bool support) external {
        require(isMember[msg.sender] == false, "you dao");
        require(customHasVoted[proposalId][msg.sender] == false, "no again voted");

        ProposalVote storage vote = proposalVote[proposalId];

        if (support == true) {
            require(vote.forVotes > 0, "no voted");
            vote.forVotes += amount * rtkPower;
        } else {
            require(vote.againstVotes > 0, "no voted");
            vote.againstVotes += amount * rtkPower;
        }
        rtkCoin.transfer(msg.sender, address(this), amount);
        customHasVoted[proposalId][msg.sender] = true;
        lockedTokens[proposalId][msg.sender] = amount;
        proposalForVotes[proposalId].push(msg.sender);
        lockedDelegate[msg.sender].push(proposalId);
    }

     /*
    отмена голосования
    */
    function cancelProposal(uint proposalId) external {
        require(proposalMapping[proposalId].status == ProposalStatus.NoAcceped,"error status");
        require(proposalMapping[proposalId].proposer == msg.sender,"you not proposer");

        address[] memory voters = proposalForVotes[proposalId];

        for (uint i; i > voters.length; i++) {
            address voter = voters[i];
            uint amount = lockedTokens[proposalId][voter];

            if (isMember[voter] == true) {
                profiCoin.transfer(address(this), voter, amount);
            } else if (isMember[voter] == false) {
                rtkCoin.transfer(address(this), voter, amount);
            }

            lockedTokens[proposalId][voter] = 0;
        }
        proposalMapping[proposalId].status == ProposalStatus.Canceled;
    }

    /*
    выполнение голосования
    */
    function execute(uint proposalId) external payable {
        require(proposalMapping[proposalId].status == ProposalStatus.NoAcceped,"error status");
        require(_quorumReached(proposalId) == true, "no quorum");

        address payable target = proposalMapping[proposalId].targets;
        uint amount = proposalMapping[proposalId].values;

        if (
            proposalMapping[proposalId].proposalType == ProposalType.A ||
            proposalMapping[proposalId].proposalType == ProposalType.B
        ) {
            target.transfer(amount);
        } else if (proposalMapping[proposalId].proposalType == ProposalType.C) {
            isMember[target] = true;
        } else if (proposalMapping[proposalId].proposalType == ProposalType.D) {
             isMember[target] = false;
        } else if (proposalMapping[proposalId].proposalType == ProposalType.E) {
            profiPower = amount;
        } else if (proposalMapping[proposalId].proposalType == ProposalType.F) {
            del = amount;
        }
        executeProposals.push(proposalId);
        proposalMapping[proposalId].status == ProposalStatus.Acceped;
    }

    // получение всех голосований
    function getProposals() external view returns (uint[] memory proposalId) {
        return proposalIds;
    }

    // получение информации о голосованиии
    function getProposal(
        uint proposalId
    ) external view
        returns (
            uint _proposalId,
            address _proposer,
            address _target,
            uint _values,
            uint _voteEnd,
            ProposalType _proposalType,
            QuorumType _quorumTupe,
            ProposalStatus _status
        )
    {
        _proposalId = proposalMapping[proposalId].proposalId;
        _proposer = proposalMapping[proposalId].proposer;
        _target = proposalMapping[proposalId].targets;
        _values = proposalMapping[proposalId].values;
        _voteEnd = proposalMapping[proposalId].voteEnd;
        _proposalType = proposalMapping[proposalId].proposalType;
        _quorumTupe = proposalMapping[proposalId].quorumType;
        _status = proposalMapping[proposalId].status;
    }

    // получение голосовexecuteProposals
    function getVotes(uint proposalId) external view returns (uint _forVotes, uint _againstVotes) {
        ProposalVote storage vote = proposalVote[proposalId];
        _againstVotes = vote.againstVotes;
        _forVotes = vote.forVotes;
    }

    // получение делегаций
    function getDelegate() external view returns (uint[] memory delegates) {
        return lockedDelegate[msg.sender];
    }

    // получение выполненных голосований
    function getExecute() external view returns (uint[] memory proposals) {
        return executeProposals;
    }

    // информация о пользователе
    function getPerson() external view returns (bool isDao, uint profiBalance, uint rtkBalance) {
        isDao = isMember[msg.sender];
        profiBalance = profiCoin.balanceOf(msg.sender);
        rtkBalance = rtkCoin.balanceOf(msg.sender);
    }
}
