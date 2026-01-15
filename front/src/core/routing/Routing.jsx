import {createBrowserRouter} from "react-router-dom";
import ExecutePages from "../../ui/pages/ExecutePages.jsx";
import Proposal from "../../ui/pages/Proposal.jsx";
import UserPages from "../../ui/pages/UserPages.jsx";
import VotingPage from "../../ui/pages/Voting.jsx";

const routes = [
    {
        path: "/",
        element: <UserPages />,
    },
    {
        path: "/proposals",
        element: <Proposal/>
    },
    {
        path: "/execute",
        element: <ExecutePages/>
    },
    {
        path: "/voting",
        element: <VotingPage/>
    }
]

const routing = createBrowserRouter(routes);

export default routing;




