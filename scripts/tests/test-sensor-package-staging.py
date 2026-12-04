#!/usr/bin/env python3
"""Check the sensor package staging used by the standard image."""
from pathlib import Path
import re
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "integrations/sensor-proxy"


class SensorPackageStaging(unittest.TestCase):
    def test_all_local_package_sources_are_staged_unchanged(self):
        with tempfile.TemporaryDirectory() as temporary:
            tree = Path(temporary)
            subprocess.run(
                ["sh", str(ROOT / "scripts/stage-sensor-proxy-package.sh"), str(tree)],
                check=True, capture_output=True, text=True)
            staged = tree / "device/testing/iio-sensor-proxy-tetris"
            self.assertEqual((staged / "APKBUILD").read_bytes(),
                             (SOURCE / "APKBUILD").read_bytes())
            sums = re.search(r'^sha512sums="\n(.*?)^"$',
                             (SOURCE / "APKBUILD").read_text(), re.M | re.S)
            self.assertIsNotNone(sums)
            for line in sums.group(1).splitlines():
                _, name = line.split()
                if name.endswith(".tar.gz"):
                    continue
                with self.subTest(source=name):
                    self.assertEqual((staged / name).read_bytes(),
                                     (SOURCE / name).read_bytes())
            self.assertTrue((staged / "net.hadess.SensorProxy.service").is_file())


if __name__ == "__main__":
    unittest.main()
