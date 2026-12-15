import json, re, sys
MODAL = re.compile(r"\b(may|can|could|might|possibl\w*|perhaps|potential\w*|capable|able|sometimes|occasional\w*|rarely|seldom|at times|in some cases|likely|probabl\w*|risk)\b", re.I)
DEFAULT = re.compile(r"\b(usually|typically|often|generally|normally|tend\w*|commonly|most|mainly|mostly|frequently|classic|common|majority|primarily|principal|characteristic\w*)\b", re.I)
QUANT = re.compile(r"\b(some|most|many|few|half|majority|several|numerous|minority)\b", re.I)
rows = [json.loads(l) for l in open("data/faithfulness/diabetes.jsonl")]
ch = bad_ch = df = bad_df = 0
ex = []
for r in rows:
    for s in r["statements"]:
        if s.startswith("{"):
            ch += 1
            if not MODAL.search(r["sentence"]):
                bad_ch += 1; ex.append((r["sid"], s, r["sentence"]))
        elif ":- not -" in s or "not -" in s and ":-" in s:
            df += 1
            if not DEFAULT.search(r["sentence"]):
                bad_df += 1
q_sent = [r for r in rows if QUANT.search(r["sentence"])]
q_with = [r for r in q_sent if any(s.startswith("proportion(") for s in r["statements"])]
print(f"choice rules {ch}; in sentences with no possibility cue: {bad_ch}")
print(f"defaults {df}; in sentences with no typicality cue: {bad_df}")
print(f"sentences with a quantity word: {len(q_sent)}; with a proportion fact: {len(q_with)}")
for sid, s, sent in ex[:int(sys.argv[1]) if len(sys.argv) > 1 else 0]:
    print(f"  S{sid}: {sent[:110]}\n      {s[:100]}")
