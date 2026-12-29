import re
import sys
from pathlib import Path


def updated_formula(source, tag, digest, license_title):
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag) or not re.fullmatch(r"[a-f0-9]{64}", digest):
        raise ValueError("Invalid release tag or SHA-256")
    if license_title == "Macup Community License 1.0":
        license_value = ":cannot_represent # Macup Community License 1.0"
    elif license_title == "# Functional Source License, Version 1.1, MIT Future License":
        license_value = '"FSL-1.1-MIT"'
    else:
        raise ValueError("Unknown release license")
    base = "https://github.com/VitaliiDeveloper/macup/releases/download"
    pattern = rf'  url "{re.escape(base)}/v([0-9]+\.[0-9]+\.[0-9]+)/macup-\1-macos-universal.tar.gz"\n  sha256 "([a-f0-9]{{64}})"'
    pattern += r'\n  license [^\n]+'
    (current, checksum), = re.findall(pattern, source)
    version = tag[1:]
    if (version, digest) != (current, checksum):
        if tuple(map(int, version.split("."))) <= tuple(map(int, current.split("."))):
            raise ValueError("Refusing to downgrade or replace an existing release")
    replacement = f'  url "{base}/{tag}/macup-{version}-macos-universal.tar.gz"\n  sha256 "{digest}"\n  license {license_value}'
    return re.sub(pattern, replacement, source)


if __name__ == "__main__":
    formula = Path("Formula/macup.rb")
    formula.write_text(updated_formula(formula.read_text(), *sys.argv[1:]))
