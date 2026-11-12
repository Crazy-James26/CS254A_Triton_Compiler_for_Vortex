"""Check compressed cache copies against their pre-compression Git contents."""

import hashlib
import json
from pathlib import Path
import subprocess
import tarfile

ROOT = Path(__file__).resolve().parents[1]


def verify():
    storage = json.loads((ROOT/'experiments/archive_storage.json').read_text())
    tree = subprocess.check_output(['git', '-C', str(ROOT), 'ls-tree', '-r', '-z',
                                    storage['base_commit'], '--', 'experiments/runs'])
    original = {}
    for entry in tree.split(b'\0'):
        if not entry:
            continue
        metadata, path = entry.split(b'\t', 1)
        mode, kind, digest = metadata.decode().split()
        name = path.decode()
        if any(part.startswith('archive-') for part in Path(name).parts):
            assert kind == 'blob' and mode in {'100644', '100755'}
            original[name] = digest
    checked = set()
    for entry in storage['archives']:
        target = ROOT/entry['directory']/'cache.tar.gz'
        assert target.stat().st_size == entry['compressed_bytes']
        assert hashlib.sha256(target.read_bytes()).hexdigest() == entry['sha256']
        with tarfile.open(target, 'r:gz') as archive:
            for member in archive:
                name = str(Path(entry['directory'])/member.name)
                if name not in original:
                    continue
                assert member.isfile()
                data = archive.extractfile(member).read()
                header = b'blob '+str(len(data)).encode()+b'\0'
                assert hashlib.sha1(header+data).hexdigest() == original[name], name
                checked.add(name)
    assert checked == set(original), sorted(set(original)-checked)
    result = dict(status='PASS', base_commit=storage['base_commit'],
                  compressed_archives=len(storage['archives']),
                  original_tracked_files=len(checked))
    (ROOT/'experiments/archive_verification.json').write_text(json.dumps(result, indent=2)+'\n')
    return result


if __name__ == '__main__':
    print(json.dumps(verify()))
