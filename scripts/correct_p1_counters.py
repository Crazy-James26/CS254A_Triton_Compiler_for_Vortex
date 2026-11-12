"""Retain original experiments and supersede the erroneous cumulative sums."""

import json
from pathlib import Path
import re
import sys

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT/'scripts'))
from record_p0 import append


def main():
    rows = [json.loads(line) for line in (PROJECT/'experiments/results.jsonl').read_text().splitlines()]
    corrections = []
    for original in rows:
        if (original.get('phase') != 'P1' or original.get('workload') != 'attention'
                or original['status'] != 'PASS' or 'supersedes_run_id' in original):
            continue
        log = Path(original['artifacts']['log']).read_text()
        stages = re.findall(r'^STAGE \S+ cycles=(\d+)([^\n]*)', log, re.MULTILINE)
        if not stages or any('total_cycles=' in suffix for _, suffix in stages):
            continue
        corrected = json.loads(json.dumps(original))
        corrected['run_id'] = original['run_id']+'_counter_correction'
        corrected['supersedes_run_id'] = original['run_id']
        corrected['record_type'] = 'measurement_correction'
        corrected['performance']['device_cycles'] = int(stages[-1][0])
        corrected['performance']['retired_instructions'] = None
        corrected['correction_reason'] = (
            'MPM counters survive launch reset (sim/simx/core.cpp:336). The final '
            'stage cumulative count is the total since device creation; previous '
            'driver erroneously summed cumulative counts. Retired-instruction '
            'total cannot be recovered from the old log and is unavailable. '
            'This is a correction from retained evidence, not a new experiment.')
        corrections.append(corrected)
    append(corrections)


if __name__ == '__main__':
    main()
