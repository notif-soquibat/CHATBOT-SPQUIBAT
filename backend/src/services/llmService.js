import axios from 'axios';
import { LLM_CONFIG } from './constants.js';

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

const isRetryable = (err) => {
  if (err.code === 'ECONNABORTED') return false;
  if (!err.response) return true;
  const s = err.response.status;
  return s === 429 || (s >= 500 && s <= 504);
};

const callWithRetry = async (fn, label) => {
  let lastError;
  const max = LLM_CONFIG.RETRY.MAX_RETRIES;
  for (let attempt = 1; attempt <= max; attempt++) {
    try {
      return await fn();
    } catch (err) {
      lastError = err;
      console.error(`[${label}] Échec tentative ${attempt}/${max} :`, err.message);
      if (!isRetryable(err) || attempt === max) throw err;
      const delay = LLM_CONFIG.RETRY.BASE_DELAY_MS * attempt;
      await sleep(delay);
    }
  }
  throw lastError;
};

export const chat = async ({
  messages,
  temperature = 0.1,
  timeout = LLM_CONFIG.TIMEOUT_MS,
  maxTokens = 600
}) => {
  return callWithRetry(async () => {
    const url = `${LLM_CONFIG.HOST.replace(/\/$/, '')}/api/chat`;

    const headers = { 'Content-Type': 'application/json' };
    if (LLM_CONFIG.API_KEY) headers['Authorization'] = `Bearer ${LLM_CONFIG.API_KEY}`;

    const payload = {
      model: LLM_CONFIG.MODEL,
      messages,
      stream: false,
      keep_alive: '30m',
      options: {
        temperature,
        num_ctx: 4096,
        num_predict: maxTokens
      }
    };

    const response = await axios.post(url, payload, { headers, timeout });
    return response.data.message?.content || '';
  }, `Ollama/${LLM_CONFIG.MODEL}`);
};