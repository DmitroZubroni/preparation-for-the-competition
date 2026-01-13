import {createBrowserRouter} from "react-router-dom";
import Function from "../src/pages/Function.jsx";
import Proposal from "../src/pages/Proposal.jsx";
import UserInfo from "../src/pages/UserInfo.jsx";
import Execute from "../src/pages/Execute.jsx";

const routes = [

    {
        path: "/",
        element: <UserInfo/>
    },

    {
        path: "/proposal",
        element: <Proposal/>
    },

    {
        path: "func",
        element: <Function/>
    },

    {
        path: "execute",
        element: <Execute/>
    }

]

const routing = createBrowserRouter(routes);

export default routing



