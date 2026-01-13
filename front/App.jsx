import {AppProvider} from "./src/core/context.jsx";
import {RouterProvider} from "react-router-dom";
import routing from "./src/core/router.jsx";

const App = () => {
    return (
        <AppProvider>
            <RouterProvider router={routing}/>
        </AppProvider>
    )
}
export default App;