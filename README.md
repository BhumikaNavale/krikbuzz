# Krikbuzz Live
Real-time match centre. Node 22.13+, no npm packages.

    node server.js      # http://localhost:3000
    node --test         # contract test

Env (all optional): `PORT`, `DB_FILE`, `JWT_SECRET` (set it, or logins reset on restart), `ADMIN_EMAIL`, `ADMIN_PASSWORD`, `TICK_MS` (default 2000),
`LLM_URL` (full OpenAI-compatible chat completions URL: Gemini, Groq, OpenRouter), `LLM_API_KEY`, `LLM_MODEL`.
Without an LLM, commentary uses templates and moderation uses a word list.

## Deploy
Use the Dockerfile on any host with WebSocket support. Run one instance and mount a volume at /data. HTTPS comes from the host.

## Design
- Missed balls: the client sends its last `seq`; the server replays from SQLite and joins the socket to the room in one synchronous block, so there is no gap or reorder.
- No invented stats: the server computes all Ask answers. The LLM only chooses an intent. Commentary with a number not in the ball data is discarded.
- At 100,000 fans, first to break: the single Node process (fan-out, open sockets, synchronous SQLite, per-ball scorecard queries). Next step: several WebSocket nodes behind Redis pub/sub, one simulator, Postgres.
- LLM moderation fails open to the word list if the provider is down.

## Assumptions and gaps
- "3 for the next one" means an adjacent bucket.
- Only the next unstarted over accepts predictions. Ask covers the current innings.
- Not built: Redis scaling (G1), innings summary (G2), push, PWA, voice.
