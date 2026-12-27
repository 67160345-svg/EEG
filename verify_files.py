"""Check only the files listed at packaging time. Never enumerate new recordings."""
import hashlib
from pathlib import Path
base=Path(__file__).resolve().parent
paths=(base/'SHA256SUMS.txt').read_text(encoding='utf8').splitlines()
errors=[]
for line in paths:
    expected,relative=line.split('  ',1)
    f=(base/relative).resolve()
    if base not in f.parents or not f.is_file() or hashlib.sha256(f.read_bytes()).hexdigest()!=expected:
        errors.append(relative)
for item in errors: print('CHECK',item)
print(f'{len(paths)-len(errors)}/{len(paths)} transferred files match')
if errors:raise SystemExit(1)
