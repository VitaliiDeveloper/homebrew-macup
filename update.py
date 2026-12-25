import re
import sys
from pathlib import Path


def updated_formula(source, tag, digest):
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag) or not re.fullmatch(r"[a-f0-9]{64}", digest):
        raise ValueError("Invalid release tag or SHA-256")
    base = "https://github.com/VitaliiDeveloper/macup/releases/download"
    pattern = rf'  url "{re.escape(base)}/v([0-9]+\.[0-9]+\.[0-9]+)/macup-\1-macos-universal.tar.gz"\n  sha256 "([a-f0-9]{{64}})"'
    (current, checksum), = re.findall(pattern, source)
    version = tag[1:]
    if version == current and checksum == digest:
        return source
    if tuple(map(int, version.split("."))) <= tuple(map(int, current.split("."))):
        raise ValueError("Refusing to downgrade or replace an existing release")
    return re.sub(pattern, f'  url "{base}/{tag}/macup-{version}-macos-universal.tar.gz"\n  sha256 "{digest}"', source)


if __name__ == "__main__":
    formula = Path("Formula/macup.rb")
    formula.write_text(updated_formula(formula.read_text(), *sys.argv[1:]))
