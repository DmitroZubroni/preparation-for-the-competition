// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;    

import {ProfiCoin, RTKCoin} from "./Tokens.sol";
import {Governor, GovernorVotes, GovernorVotesQuorumFraction, GovernorCountingSimple, IVotes} from "./GovernanceBundle.sol";


contract Voting is Governor, GovernorVotesQuorumFraction, GovernorCountingSimple {

    // варианты кворума
    enum QuorumType {
        SimpleMajority,
        SuperMajority,
        Weigth
    }

    // вариантфы голосования
    enum ProposalType {
        A, B, C, D, E, F
    }

    // варианты статуса голосования
    enum ProposalStatus {
        Acceped, NoAcceped, Canceled
    }

    // структура предлодения
    struct ProposalLib {
        uint256 proposalId;
        address proposer;
        address payable targets;
        uint256 values;
        uint256 voteStart;
        uint256 voteEnd;
        string description;
        QuorumType quorumType;
        ProposalType proposalType;
        ProposalStatus proposalStatus;
        uint priority;
        uint eventType;
    }

    // все айди предложений
    uint256[] public allProposalIds;

    // айди выполненных предлоджжений
    uint256[] public executedProposalIds;

    // инициализация токенов
    ProfiCoin profiCoin;
    RTKCoin rtkCoin;

    // сила профи токена 
    uint profiPower;

    // делитель силы ртк токена
   uint del;

    // сила ртк токена
    function rtkPower() public view returns (uint) {
        return profiPower / del;
    }
    // длительность голосования
    uint period = 12;

    // задержка перед голосованием
    uint delay = 0;

    // участник дао или нет
    mapping(address => bool) public isMember;

    // проголосовал или нет
    mapping(address => mapping(uint => bool)) isVoted;

    // каким количество токенов проголосовал 
    mapping(address => mapping(uint => uint)) votedAmount;

    // список делегаций
    mapping(address => uint[]) delegation;

    // список всеъ проголосовавших
    mapping(uint => address[]) votedList;

    // информация о предлодение
    mapping(uint => ProposalLib) proposals;

    // количество голосов по предложению
    mapping(uint => ProposalVote) propVote;

    // определяем участников дао и выпускаем ртк токен на контракт
    constructor (address tom, address ben, address rick, address _profiCoin, address _rtkCoin) Governor("DAO") GovernorVotesQuorumFraction(1) GovernorVotes(IVotes(_profiCoin)) {
       
        profiCoin = ProfiCoin(_profiCoin);
        rtkCoin = RTKCoin(_rtkCoin);

        isMember[tom] = true;
        isMember[ben] = true;
        isMember[rick] = true;

        rtkCoin.mint(address(this), 20_000_000 * 10 ** 12);
    }

    /*
    возвращаем длительность голосования
    */
    function votingPeriod() public view override returns (uint256) {
        return period;
    }


    /*
    возвращаем задержку перед голосованием 
    */
    function  votingDelay() public view override returns (uint256) {
        return delay;
    }


    /*
    покупка ртк токена
    */
    function buyRTK(uint256 amount) public payable {
        require(isMember[msg.sender] == false, "you dao");
        require(msg.value >= amount * rtkCoin.price(), "not enough ether");
        rtkCoin.transfer(address(this), msg.sender, amount);
    }

    /*
    проверка достижения кворума
    в зависимоти от того какой тип кворума проверяется бизнк=ес логика
    */
    function _quorumReached(uint proposalId) internal view virtual override(Governor, GovernorCountingSimple) returns(bool) {
        ProposalVote storage vote = propVote[proposalId];
        uint totalVotes = vote.forVotes + vote.againstVotes;

        if(proposals[proposalId].quorumType == QuorumType.SimpleMajority) {
            return vote.forVotes > totalVotes / 2 + 1;
        } else if(proposals[proposalId].quorumType == QuorumType.SuperMajority) {
            return vote.forVotes >= totalVotes / 3 * 2;
        } else if(proposals[proposalId].quorumType == QuorumType.Weigth) {
            return vote.forVotes > vote.againstVotes;
        }
    
        }


    /*
    создание голосования
    сначала функция смотрит какой тип голосования 
    после проверяет соответсивме с ктипом кворума
    создаёт айди предложения
    добавляет данныый айди в список всех предложений 
    и создаёт сущность голосования

    */
    function createProposal(uint _delay, uint _period, address payable  _targets, uint256 _values, string memory _description, QuorumType _quorumType, ProposalType _proposalType) public {
        require(isMember[msg.sender], "only members can create proposals");

        address[] memory target = new address[](1);
        uint[] memory value = new uint[](1);
        bytes[] memory calldatas = new bytes[](1);

        if(_proposalType == ProposalType.A) {
            require(_quorumType == QuorumType.Weigth, "not quorum type");
            target[0] = _targets;
            value[0] = _values;
            calldatas[0] = abi.encodeWithSignature("transfer", _targets);

        } else if(_proposalType == ProposalType.B){
            require(_quorumType == QuorumType.Weigth, "not quorum type");
            target[0] = _targets;
            value[0] = _values;
            calldatas[0] = abi.encodeWithSignature("transfer", _targets);

        } else if(_proposalType == ProposalType.C){
            require(_quorumType == QuorumType.SimpleMajority || _quorumType == QuorumType.SuperMajority , "not quorum type");
            target[0] = _targets;
            value[0] = _values;
            calldatas[0] = abi.encodeWithSignature("addMember", _targets);

        } else if(_proposalType == ProposalType.D){
            require(_quorumType == QuorumType.SimpleMajority || _quorumType == QuorumType.SuperMajority , "not quorum type");
            target[0] = _targets;
            value[0] = _values;
            calldatas[0] = abi.encodeWithSignature("removeMember", _targets);

        } else if(_proposalType == ProposalType.E) {
            require(_quorumType == QuorumType.SimpleMajority || _quorumType == QuorumType.SuperMajority , "not quorum type");
            target[0] = _targets;
            value[0] = _values;
            calldatas[0] = abi.encodeWithSignature("setProfiPower", _values);

        } else if(_proposalType == ProposalType.F) {
            require(_quorumType == QuorumType.SimpleMajority || _quorumType == QuorumType.SuperMajority , "not quorum type");
            target[0] = _targets;
            value[0] = _values;
            calldatas[0] = abi.encodeWithSignature("setRTKPower", _values);
        }

        uint ID = super.propose(target, value, calldatas, _description);
        allProposalIds.push(ID); 

        proposals[ID] = ProposalLib({
        proposalId: ID,
        proposer: msg.sender,
        targets: _targets,
        values: _values,
        voteStart: block.timestamp + _delay,
        voteEnd: block.timestamp + _delay + _period,
        description: _description,
        quorumType: _quorumType,
        proposalType: _proposalType,
        proposalStatus: ProposalStatus.NoAcceped ,
        priority: 1,
        eventType: 1
        });
    }


    /*
    функия голосования
    проверяет является ли участник членом дао и не галосовал ли он до этого
    после чего учитывает его голос  
    списывает с него профи токены и заночсит информацию о его голосе в блокчейн
    */
    function castVote(uint256 proposalId, bool support, uint256 amount) public {
        require(isMember[msg.sender] == true, "you not dao");
        require(isVoted[msg.sender][proposalId] == false, "you already voted");

        ProposalVote storage vote = propVote[proposalId];

        if(support == true) {
            vote.forVotes +=amount * profiPower;
        } else {
            vote.againstVotes += amount * profiPower;
        }

        profiCoin.transfer(msg.sender, address(this), amount);
        isVoted[msg.sender][proposalId] = true;
        votedAmount[msg.sender][proposalId] = amount;
        votedList[proposalId].push(msg.sender);
    }


    /*
    функции делегации
    проверяет участник не является членом дао и не галосовал ли он до этого что уже кто то проголосовал по предложению
    после чего учитывает его голос  
    списывает с него rtk токены и заночсит информацию о его голосе в блокчейн
    */
    function delegate(uint256 proposalId, bool support, uint256 amount) public {
        require(isMember[msg.sender] == false, "you dao");
        require(isVoted[msg.sender][proposalId] == false, "you already voted");

        ProposalVote storage vote = propVote[proposalId];

        if(support == true) {
            require(vote.forVotes > 0);
            vote.forVotes += amount * rtkPower();
        } else {
            require(vote.againstVotes > 0);
            vote.againstVotes += amount * rtkPower();
        }

        rtkCoin.transfer(msg.sender, address(this), amount);
        isVoted[msg.sender][proposalId] = true;
        votedAmount[msg.sender][proposalId] = amount;
        votedList[proposalId].push(msg.sender);
        delegation[msg.sender].push(proposalId);
    }


    /*
    отмена голосования
    проверяет что тот кто отменяет голосование его создал и что оно еще активно
    после чего получает список всех тех кто проголосовал 
    проходитс по этому списку смотря кто сколько вложил токенов
    после возращает эти токену проголосовавшему
    после чего отмечает голосование в блокчейне как отменённое
    */
    function cancelProposal(uint proposalId) public {
        require(msg.sender == proposals[proposalId].proposer, "you not proposer");
        require(proposals[proposalId].proposalStatus == ProposalStatus.NoAcceped , "proposal not active");

        address[] storage voters = votedList[proposalId];

        for(uint i; i > voters.length; i++) {
            address voter = voters[i];
            uint getAmount = votedAmount[voter][proposalId];

            if(isMember[voter] == true) {
                profiCoin.transfer(proposals[proposalId].proposer, voter, getAmount);
            } else {
                rtkCoin.transfer(address(this), voter, getAmount);
            }
        }

        proposals[proposalId].proposalStatus = ProposalStatus.Canceled;
    }


    /*
    выполнение голосования
    проверяет что кворум достигнут и голосование активно
    после в зависимости от типа голосования выполняет бизнес логику
    */
    function executeProposal(uint proposalId) public payable {
        require(_quorumReached(proposalId) == true, "not quorum");
        require(proposals[proposalId].proposalStatus == ProposalStatus.NoAcceped , "proposal not active");

        ProposalLib storage prop = proposals[proposalId]; 
        address payable from = prop.targets;
        uint value = prop.values;

        if(prop.proposalType == ProposalType.A ) {
            prop.targets.transfer(value);
        } else if (prop.proposalType == ProposalType.B) {
            prop.targets.transfer(value);
        } else if(prop.proposalType == ProposalType.C) {
            isMember[from] = true;
        } else if(prop.proposalType == ProposalType.D) {
            isMember[from] = false;
        } else if(prop.proposalType == ProposalType.E) {
            profiPower = value;
        } else if(prop.proposalType == ProposalType.F) {
            del = value;
        }

        proposals[proposalId].proposalStatus = ProposalStatus.Acceped;
        executedProposalIds.push(proposalId);
    }


    /*
    получение информации о пользолвателе
    */
    function getUserInfo() public view returns(bool isDAO, uint profiBalance, uint rtkBalance) {
        isDAO = isMember[msg.sender];
        profiBalance = profiCoin.balanceOf(msg.sender);
        rtkBalance = rtkCoin.balanceOf(msg.sender);
    }


    /*
    получение всех айди голосований
    */
    function getProposalIds() public view returns(uint[] memory proposalIds) {
        return allProposalIds;
    }

    /*
    получение айди выполненных голосований
    */
    function getExecuteProposalIds() public view returns(uint[] memory executeProposalIds) {
        return executedProposalIds;
    }

    /*
    получение информации о голосовании
    */
    function getProposals(uint proposalId) public view returns(
        address proposer, 
        address targets, 
        uint values, 
        string memory description, 
        uint voteEnd,
        QuorumType quorumType,
        ProposalType proposalType,
        ProposalStatus proposalStatus) {


        ProposalLib storage prop = proposals[proposalId];

        proposer = prop.proposer;
        targets = prop.targets;
        values = prop.values;
        description = prop.description;
        voteEnd = prop.voteEnd;
        quorumType = prop.quorumType;
        proposalType = prop.proposalType;
        proposalStatus = prop.proposalStatus;
    }

    /*
    получение голосов по предлождению
    */
    function getVotes(uint proposalId) public  view returns(uint forVotes, uint againVotes) {
        ProposalVote storage vote = propVote[proposalId];

        forVotes = vote.forVotes;
        againVotes =  vote.againstVotes;
    }

    /*
    получение делегаций пользователя
    */
    function getDelegation() public view returns(uint[] memory delegations) {
        delegations = delegation[msg.sender];
    }
}