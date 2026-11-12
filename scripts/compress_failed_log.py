"""Losslessly retain the stopped SimX diagnostic, without its 10 GB padding."""
import gzip
import hashlib
import json
from pathlib import Path
import socket

assert socket.gethostname().split('.')[0] in {f'c0{i}' for i in range(6)}
path = Path(__file__).resolve().parents[1]/'experiments/runs/P4/slurm-644970.log'
if not path.exists():
    raise SystemExit('original already archived or absent')
size = path.stat().st_size
digest = hashlib.sha256()
archive = path.with_suffix('.log.gz')
with path.open('rb') as source, gzip.open(archive, 'wb', compresslevel=1) as target:
    while block := source.read(4*1024*1024):
        digest.update(block)
        target.write(block)
verified = hashlib.sha256()
with gzip.open(archive, 'rb') as stream:
    while block := stream.read(4*1024*1024):
        verified.update(block)
assert verified.digest() == digest.digest()
assert path.stat().st_size == size
record = dict(original=str(path), archive=str(archive), bytes=size,
              compressed_bytes=archive.stat().st_size, sha256=digest.hexdigest(),
              verified=True, node=socket.gethostname())
archive.with_suffix('.manifest.json').write_text(json.dumps(record, indent=2)+'\n')
path.unlink()
print(json.dumps(record), flush=True)
