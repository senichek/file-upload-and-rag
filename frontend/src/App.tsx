import { withAuthenticator, Button, Heading } from '@aws-amplify/ui-react';
import '@aws-amplify/ui-react/styles.css';
import { type AuthUser } from "aws-amplify/auth";
import { type UseAuthenticator } from "@aws-amplify/ui-react-core";

type AppProps = {
  signOut?: UseAuthenticator["signOut"];
  user?: AuthUser;
};

function App({ signOut, user }: AppProps) {

  return (
    <>
      <div>
        <Heading level={1}>Hello {user?.username}</Heading>
        <Button onClick={signOut}>Sign out</Button>
      </div>
    </>
  )
}

export default withAuthenticator(App)
