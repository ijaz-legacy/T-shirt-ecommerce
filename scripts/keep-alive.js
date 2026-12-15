// keep-alive.js — ping the backend health endpoint so the free host does not sleep.
// Usage:  node scripts/keep-alive.js
//        BACKEND_URL=https://your-api.example.com node scripts/keep-alive.js
//
// On Windows you can run it in the background with:
//   start /b node scripts/keep-alive.js
// Or schedule it with Task Scheduler / cron every 10 minutes.

const BACKEND_URL = (process.env.BACKEND_URL || 'https://t-shirt-ecommerce.onrender.com').replace(/\/$/, '')
const HEALTH_PATH = process.env.HEALTH_PATH || '/api/health'
const INTERVAL_MS = Number(process.env.INTERVAL_MS || 14 * 60 * 1000) // 14 minutes (Render sleeps after 15 min)

async function ping() {
  const url = `${BACKEND_URL}${HEALTH_PATH}`
  const started = Date.now()
  try {
    const res = await fetch(url, { method: 'GET' })
    const ms = Date.now() - started
    console.log(`[${new Date().toISOString()}] ${res.status} ${url} (${ms} ms)`)
  } catch (err) {
    console.error(`[${new Date().toISOString()}] ping failed: ${err && err.message ? err.message : err}`)
  }
}

console.log(`Keep-alive started. Pinging ${BACKEND_URL}${HEALTH_PATH} every ${INTERVAL_MS / 60000} min.`)
ping()
setInterval(ping, INTERVAL_MS)
