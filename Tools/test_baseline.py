"""Tests for Tools/baseline, the gate's 1,000-line limit per code file.

Intent source: the owner's rule of a 1,000-line limit per code file in every
project, where a file over it today is listed in .baseline-long-files and may
shrink but never grow. Each test runs the program as the gate does, on a
scratch git working copy.
"""
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

PROGRAM = Path(__file__).resolve().parent / "baseline"
LIST_HEADER = (
    "# Code files over the size limit when this list was written: path, tab, lines.\n"
    "# A listed file may shrink but not grow. Remove a line when its file is under the limit.\n"
)


def swift(lines):
    return "import Foundation\n" + "let value = 1\n" * (lines - 1)


class SizeCheck(unittest.TestCase):
    def setUp(self):
        self.work = Path(tempfile.mkdtemp(prefix="baseline-size-"))
        self.addCleanup(shutil.rmtree, self.work)
        subprocess.run(["git", "init", "-q", str(self.work)], check=True)
        (self.work / "Loont").mkdir()

    def write(self, rel, text):
        path = self.work / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)

    def size(self):
        return subprocess.run([sys.executable, "-B", str(PROGRAM), "size", "."],
                              cwd=self.work, capture_output=True, text=True)

    def test_a_new_code_file_over_1000_lines_fails_and_1000_passes(self):
        self.write("Loont/Fits.swift", swift(1000))
        fits = self.size()
        self.assertEqual(fits.returncode, 0, fits.stdout)
        self.assertEqual(fits.stdout.splitlines(), ["size: 0 files over 1000 lines, 0 problems"])
        self.write("Loont/TooLong.swift", swift(1001))
        too_long = self.size()
        self.assertEqual(too_long.returncode, 1)
        self.assertEqual(too_long.stdout.splitlines(), [
            "fail: Loont/TooLong.swift has 1001 lines and is not on the list",
            "size: 1 files over 1000 lines, 1 problems",
            "next: split the file; listed files may shrink but never grow",
        ])

    def test_a_listed_file_may_shrink_but_not_grow(self):
        self.write(".baseline-long-files", LIST_HEADER + "Loont/Long.swift\t1200\n")
        self.write("Loont/Long.swift", swift(1200))
        self.assertEqual(self.size().returncode, 0)
        self.write("Loont/Long.swift", swift(1201))
        grew = self.size()
        self.assertEqual(grew.returncode, 1)
        self.assertIn("fail: Loont/Long.swift grew from 1200 to 1201 lines", grew.stdout.splitlines())
        self.write("Loont/Long.swift", swift(1199))
        shrank = self.size()
        self.assertEqual(shrank.returncode, 0, shrank.stdout)
        self.assertIn("note: Loont/Long.swift shrank from 1200 to 1199 lines; update the list",
                      shrank.stdout.splitlines())

    def test_documents_ignored_files_dependencies_and_bundles_do_not_count(self):
        self.write(".gitignore", "Scratch/\n")
        self.write("docs/PRD.md", "A line of the product document.\n" * 2000)
        self.write("Scratch/Probe.swift", swift(2000))
        self.write("Pods/Dependency/Dependency.swift", swift(2000))
        self.write("docs/app.min.js", "var x = 1;\n" * 2000)
        result = self.size()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertEqual(result.stdout.splitlines(), ["size: 0 files over 1000 lines, 0 problems"])


if __name__ == "__main__":
    unittest.main()
