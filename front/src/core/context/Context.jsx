import {createContext, useEffect, useState} from "react";
import VotingService from "../../service/VotingService.jsx";

const AtlantContext = createContext({})

const AppProvider = ({ children }) => {

    const [wallet, setWallets] = useState(localStorage.getItem("wallet"));
    const [person, setPerson] = useState({isDAO: false, profiBalance: 0, rtkBalance: 0});

    const login = async () => {
        const info = await window.ethereum.request({method: "eth_requestAccounts"})
        const walletAddress = info[0]
        setWallets(walletAddress)
        localStorage.setItem("wallet", walletAddress)
        console.log(walletAddress)
    }

    const logout = async () => {
        await setWallets("")
        localStorage.removeItem("wallet")
    }


    useEffect(() => {
        (async () => {
            const info = await VotingService.getUserInfo(wallet)
            setPerson(info)
        }) ()
    }, [wallet])


    const values = {
        wallet,
        person,
        login,
        logout,
    }

    return <AtlantContext.Provider value={values}>{children}</AtlantContext.Provider>
}

export {AppProvider, AtlantContext}