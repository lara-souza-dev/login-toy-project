import './App.css'
import { ApolloClient, InMemoryCache, HttpLink, ApolloLink } from "@apollo/client";
import { ApolloProvider } from "@apollo/client/react";
import { onError } from "@apollo/client/link/error";
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import Home from './Components/Home.tsx'
import Login from './Components/Login.tsx';
import SignUp from './Components/SignUp.tsx';
import Welcome from './Components/Welcome.tsx';

const errorLink = onError(({ graphQLErrors }) => {
  if (graphQLErrors) {
    graphQLErrors.map(({ message }) =>
      alert(`GraphQL error: ${message}`)
    )
  }
})

const link = ApolloLink.from([
  errorLink,
  new HttpLink({ uri: import.meta.env.VITE_API_URL }),
])

const client = new ApolloClient({
  cache: new InMemoryCache(),
  link: link,
})

function App() {
  return (
    <ApolloProvider client={client}>
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/login" element={<Login />} />
          <Route path="/signup" element={<SignUp />} />
          <Route path="/welcome" element={<Welcome />} />
        </Routes>
      </BrowserRouter>
    </ApolloProvider>
  )
}

export default App