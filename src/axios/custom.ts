import axios from "axios";

const customFetch = axios.create({
    baseURL: import.meta.env.DEV ? "http://localhost:3000" : "/api",
    headers: {
        Accept: "application/json"
    }
})

export default customFetch;