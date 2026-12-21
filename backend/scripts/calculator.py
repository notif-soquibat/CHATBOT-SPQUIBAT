import sys
import json
import re

LABEL_NUM = re.compile(r"(^|[_ ])(MOIS|ANNEE|JOUR|TRIMESTRE|SEMAINE|PERIODE|CODE|NUM|NUMERO|ID|RANG)([_ ]|$)", re.I)
AVG_LIKE = re.compile(r"MOYEN|TAUX|PCT|POURCENT|RATIO|PRIX", re.I)
TIME_LIKE = re.compile(r"MOIS|ANNEE|DATE|JOUR|TRIMESTRE|SEMAINE|PERIODE", re.I)

def is_num(v):
    return isinstance(v, (int, float)) and not isinstance(v, bool)

def analyze(records):
    if not records:
        return {
            "total_rows": 0,
            "aggregates": {},
            "visual": {"type": "kpi", "recommended_chart": None, "columns": []}
        }

    cols = list(records[0].keys())
    num_cols = [
        c for c in cols
        if all(is_num(r.get(c)) or r.get(c) is None for r in records)
        and any(is_num(r.get(c)) for r in records)
    ]
    measure_cols = [c for c in num_cols if not LABEL_NUM.search(c)]
    label_cols = [c for c in cols if c not in measure_cols]

    aggregates = {}
    for c in measure_cols:
        vals = [r[c] for r in records if is_num(r.get(c))]
        if not vals:
            continue
        s = sum(vals)
        stats = {
            "avg": round(s / len(vals), 3),
            "min": min(vals),
            "max": max(vals),
            "count": len(vals)
        }
        if not AVG_LIKE.search(c):
            stats = {"sum": round(s, 3), **stats}
        aggregates[c] = stats

    n = len(records)
    time_like = any(TIME_LIKE.search(c) for c in cols)

    if n == 1 and len(measure_cols) <= 4:
        visual = {"type": "kpi", "recommended_chart": None}
    elif measure_cols and time_like and 2 <= n <= 36:
        visual = {"type": "chart", "recommended_chart": "line"}
    elif measure_cols and label_cols and 2 <= n <= 12:
        visual = {"type": "chart", "recommended_chart": "bar"}
    else:
        visual = {"type": "table", "recommended_chart": None}

    visual["columns"] = cols
    return {"total_rows": n, "aggregates": aggregates, "visual": visual}

def main():
    try:
        raw = sys.stdin.buffer.read().decode("utf-8")
        records = json.loads(raw) if raw.strip() else []
        out = analyze(records)
        sys.stdout.buffer.write(json.dumps(out, ensure_ascii=False).encode("utf-8"))
    except Exception as e:
        sys.stderr.write(f"Erreur Python : {str(e)}\n")
        sys.exit(1)

if __name__ == "__main__":
    main()