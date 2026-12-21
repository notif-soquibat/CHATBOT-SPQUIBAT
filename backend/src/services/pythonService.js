import { spawn } from 'child_process';
import path from 'path';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const PYTHON_SCRIPT = path.resolve(__dirname, '../../scripts/calculator.py');
const PYTHON_BIN = process.env.PYTHON_BIN || 'python';
const PYTHON_TIMEOUT_MS = 10000;

const LABEL_NUM = /(^|[_ ])(MOIS|ANNEE|JOUR|TRIMESTRE|SEMAINE|PERIODE|CODE|NUM|NUMERO|ID|RANG)([_ ]|$)/i;
const AVG_LIKE = /MOYEN|TAUX|PCT|POURCENT|RATIO|PRIX/i;
const TIME_LIKE = /MOIS|ANNEE|DATE|JOUR|TRIMESTRE|SEMAINE|PERIODE/i;
const isNum = (v) => typeof v === 'number' && !Number.isNaN(v);
const round3 = (x) => Math.round(x * 1000) / 1000;

function jsFallback(records) {
  const n = records.length;
  const cols = Object.keys(records[0]);
  const numCols = cols.filter(
    (c) => records.some((r) => isNum(r[c])) && records.every((r) => r[c] == null || isNum(r[c]))
  );
  const measureCols = numCols.filter((c) => !LABEL_NUM.test(c));
  const labelCols = cols.filter((c) => !measureCols.includes(c));

  const aggregates = {};
  for (const c of measureCols) {
    const vals = records.map((r) => r[c]).filter(isNum);
    const sum = vals.reduce((a, b) => a + b, 0);
    let min = vals[0], max = vals[0];
    for (const v of vals) { if (v < min) min = v; if (v > max) max = v; }
    const stats = { avg: round3(sum / vals.length), min, max, count: vals.length };
    aggregates[c] = AVG_LIKE.test(c) ? stats : { sum: round3(sum), ...stats };
  }

  const timeLike = cols.some((c) => TIME_LIKE.test(c));
  let type = 'table';
  let recommended_chart = null;
  if (n === 1 && measureCols.length <= 4) type = 'kpi';
  else if (measureCols.length && timeLike && n >= 2 && n <= 36) { type = 'chart'; recommended_chart = 'line'; }
  else if (measureCols.length && labelCols.length && n >= 2 && n <= 12) { type = 'chart'; recommended_chart = 'bar'; }

  return { total_rows: n, aggregates, visual: { type, recommended_chart, columns: cols } };
}

export const runPythonCalculator = (recordset) =>
  new Promise((resolve) => {
    if (!recordset || recordset.length === 0) {
      return resolve({
        total_rows: 0,
        aggregates: {},
        visual: { type: 'kpi', recommended_chart: null, columns: [] }
      });
    }

    let done = false;
    let timer;
    const finish = (result) => {
      if (done) return;
      done = true;
      clearTimeout(timer);
      resolve(result);
    };

    const fallback = (why) => {
      console.warn(`[Python Fallback JS] ${why}`);
      finish(jsFallback(recordset));
    };

    const py = spawn(PYTHON_BIN, [PYTHON_SCRIPT], {
      env: { ...process.env, PYTHONIOENCODING: 'utf-8' }
    });

    timer = setTimeout(() => {
      py.kill();
      fallback('Timeout Python');
    }, PYTHON_TIMEOUT_MS);

    let stdout = '';
    let stderr = '';
    py.stdout.setEncoding('utf8');
    py.stderr.setEncoding('utf8');

    py.stdout.on('data', (d) => { stdout += d; });
    py.stderr.on('data', (d) => { stderr += d; });
    py.stdin.on('error', () => {});

    py.stdin.end(JSON.stringify(recordset));

    py.on('error', (e) => fallback(`Lancement impossible (${PYTHON_BIN}) : ${e.message}`));
    py.on('close', (code) => {
      try {
        if (code !== 0) throw new Error(`Code sortie ${code}`);
        finish(JSON.parse(stdout));
      } catch (err) {
        fallback(`${err.message} | stderr : ${stderr.trim().slice(0, 300)}`);
      }
    });
  });