import React from "react";
import { createRoot } from "react-dom/client";

function App(){
  return (
    <div style={{padding:20,fontFamily:"system-ui,Arial"}}>
      <h2>Crypto Scout V2 — Web</h2>
      <p>Frontend is up. API check:</p>
      <ApiStatus/>
    </div>
  );
}

function ApiStatus(){
  const [status, setStatus] = React.useState("checking...");
  React.useEffect(()=>{
    fetch("/api/health").then(r=>r.json()).then(j=>setStatus(JSON.stringify(j))).catch(e=>setStatus(String(e)));
  },[]);
  return <pre>{status}</pre>;
}

createRoot(document.getElementById("root")).render(<App/>);
