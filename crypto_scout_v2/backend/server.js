import express from "express";
import cors from "cors";

const app = express();
app.use(cors());
app.use(express.json());

app.get("/api/health", (req,res)=>{
  res.json({ ok:true, service:"crypto-scout-backend", ts: Date.now() });
});

// sample endpoints
app.get("/api/hikes", (req,res)=>{
  res.json({
    xrp:{ "1m": 0.5, "10m": 1.2, "20m": -0.3, "30m": 0.0, "60m": 2.1 },
    doge:{ "1m": -0.1, "10m": 0.2, "20m": 0.4, "30m": 0.9, "60m": 1.3 }
  });
});

app.get("/api/whales", (req,res)=>{
  res.json({
    xrp: [
      { time: Math.floor(Date.now()/1000)-120, price_change_pct: 0.8, last_volume: 120000 },
      { time: Math.floor(Date.now()/1000)-60, price_change_pct: 1.5, last_volume: 350000 }
    ]
  });
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, ()=> console.log("Backend running on port", PORT));
