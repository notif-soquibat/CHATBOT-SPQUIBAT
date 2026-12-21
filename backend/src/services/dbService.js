import sql from 'mssql';
import { DB_CONFIG } from './constants.js';

let poolInstance = null;
let poolPromise = null;

export const getPool = async () => {
  if (poolInstance && poolInstance.connected) {
    return poolInstance;
  }

  // Évite les connexions multiples en parallèle si deux requêtes arrivent ensemble
  if (poolPromise) {
    return poolPromise;
  }

  const config = {
    server: DB_CONFIG.SERVER,
    database: DB_CONFIG.DATABASE,
    user: DB_CONFIG.USER,
    password: DB_CONFIG.PASSWORD,
    options: {
      instanceName: DB_CONFIG.INSTANCE,
      encrypt: DB_CONFIG.OPTIONS.ENCRYPT,
      trustServerCertificate: DB_CONFIG.OPTIONS.trustServerCertificate,
      requestTimeout: DB_CONFIG.OPTIONS.requestTimeout
    },
    pool: {
      max: DB_CONFIG.POOL.MAX,
      min: DB_CONFIG.POOL.MIN,
      idleTimeoutMillis: DB_CONFIG.POOL.IDLE_TIMEOUT
    }
  };

  poolPromise = new sql.ConnectionPool(config)
    .connect()
    .then((pool) => {
      poolInstance = pool;
      poolInstance.on('error', (err) => {
        console.error('[DB POOL ERROR]', err.message);
        poolInstance = null;
        poolPromise = null;
      });
      return poolInstance;
    })
    .catch((err) => {
      console.error('[DB CONNECTION FAILED]', err.message);
      poolInstance = null;
      poolPromise = null;
      throw err;
    });

  return poolPromise;
};

export const executeQuery = async (queryText) => {
  const startTime = Date.now();
  const pool = await getPool();

  try {
    const request = pool.request();
    const result = await request.query(queryText);
    const durationMs = Date.now() - startTime;

    return {
      recordset: result.recordset || [],
      rowsCount: (result.recordset || []).length,
      durationMs
    };
  } catch (err) {
    console.error('[SQL EXECUTION ERROR]', err.message);
    throw new Error(`Erreur SQL Server : ${err.message}`);
  }
};

export const testConnection = async () => {
  const pool = await getPool();
  const res = await pool.request().query('SELECT 1 AS ping');
  return (res.recordset || []).length > 0;
};