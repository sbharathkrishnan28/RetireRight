import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import apiRouter from './routes/api.js';
import authRouter from './routes/authRoutes.js';

const app = express();
const PORT = process.env.PORT || 3000;

// ── Middleware ──
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// ── Routes ──
app.use('/api', apiRouter);
app.use('/api/auth', authRouter);

// ── 404 Handler ──
app.use((_req, res) => {
  res.status(404).json({ error: 'Not Found' });
});

// ── Error Handler ──
app.use((err, _req, res, _next) => {
  console.error('Server Error:', err.message);
  res.status(500).json({ error: 'Internal Server Error' });
});

// ── Start ──
app.listen(PORT, () => {
  console.log(`\n🚀 FutureLoop Backend running at http://localhost:${PORT}`);
  console.log(`   Health check: http://localhost:${PORT}/api/health\n`);
});

export default app;
