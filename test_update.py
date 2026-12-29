import unittest
from pathlib import Path

from update import updated_formula

community = "Macup Community License 1.0"
fsl = "# Functional Source License, Version 1.1, MIT Future License"


class FormulaTests(unittest.TestCase):
    def test_only_newer_verified_releases_can_change_the_formula(self):
        source = Path("Formula/macup.rb").read_text()
        digest = "a" * 64
        result = updated_formula(source, "v999.10.0", digest, community)
        self.assertIn("/v999.10.0/macup-999.10.0-macos-universal.tar.gz", result)
        self.assertIn(f'sha256 "{digest}"', result)
        self.assertIn(source[source.index("  def caveats"):], result)
        self.assertIn("  license :cannot_represent # Macup Community License 1.0\n", result)
        self.assertEqual(updated_formula(result, "v999.10.0", digest, community), result)
        for tag, checksum in [("v999.9.9", digest), ("v999.10.0", "b" * 64),
                              ("v999.11.0", "bad"), ("v999.11.0-check", digest)]:
            with self.assertRaises(ValueError):
                updated_formula(result, tag, checksum, community)

    def test_license_comes_from_the_archive(self):
        source = Path("Formula/macup.rb").read_text()
        digest = "a" * 64
        result = updated_formula(source, "v999.10.0", digest, fsl)
        self.assertIn('  license "FSL-1.1-MIT"\n', result)
        repaired = updated_formula(result, "v999.10.0", digest, community)
        self.assertEqual(repaired, updated_formula(source, "v999.10.0", digest, community))
        for title in ["", "Unknown license"]:
            with self.assertRaises(ValueError):
                updated_formula(source, "v999.10.0", digest, title)
