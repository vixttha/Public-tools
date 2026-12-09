"""Verify installed bytes, replay the complete native suite and exercise the live CLI."""
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parent.parent

def git(repo, *args):
    return subprocess.check_output(["git", "-C", str(repo), *args])

def tree(repo):
    result = {}
    for entry in git(repo, "ls-tree", "-r", "-z", "HEAD").split(b"\0"):
        if not entry:
            continue
        metadata, path = entry.split(b"\t", 1)
        mode, kind, sha = metadata.decode().split()
        assert kind == "blob", entry
        result[path.decode()] = {"mode": mode, "sha": sha}
    return result

def init(repo):
    repo.mkdir()
    git(repo, "init", "-q")
    git(repo, "config", "user.name", "Public-tools fixture")
    git(repo, "config", "user.email", "fixture@example.invalid")
    git(repo, "config", "core.autocrlf", "false")
    git(repo, "config", "core.safecrlf", "false")

def commit(repo):
    git(repo, "add", "--all")
    git(repo, "commit", "-qm", "Synthetic qualification fixture")

def main():
    m = json.loads((ROOT / "install-manifest.json").read_text(encoding="utf-8"))
    assert m["schema_version"] == 1 and m["example_only"] is False
    assert m["package"] == "Code-Stack" and m["package_version"] == "v0.0.3.4"
    assert m["source_repository"] == "vixttha/Code-Stack"
    assert m["source_commit"] == "4a94d861e99355f4bc6f809a4190a933b532c65b"
    assert m["target_repository"] == "vixttha/Public-tools"
    assert m["install_branch"] == "Code-Stack" and m["product_branch"] == "main"
    assert m["target_baseline_sha"] == "e7820bcc66085abfd63ec519052b09e2c1adb269"
    assert (ROOT / "VERSION").read_text().strip() == m["package_version"]
    expected = m["package_files"]
    assert len(expected) == 30
    actual = tree(ROOT)
    extras = {"install-manifest.json", "INSTALLATION.md", "verification/check_install.py", ".github/workflows/code-stack-smoke.yml"}
    assert set(actual) == set(expected) | extras, sorted(set(actual) ^ (set(expected) | extras))
    assert {p: actual[p] for p in expected} == expected
    assert {p.name for p in (ROOT / "state").iterdir()} == {"README.md"}
    print("INSTALLATION: 30 exact source blob/mode entries; empty host state", flush=True)
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        fixture = tmp / "kit"
        init(fixture)
        for name, entry in expected.items():
            path = PurePosixPath(name)
            assert not path.is_absolute() and ".." not in path.parts
            dest = fixture.joinpath(*path.parts)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(git(ROOT, "cat-file", "blob", entry["sha"]))
        commit(fixture)
        assert tree(fixture) == expected
        # Three compatibility tests read two exact historical upstream commits.
        # Import only the required public Git objects into the disposable fixture.
        for revision in ("da61fb92b41f024481b739709757954bdd56ded1", "5c42f75de16f16070280847dd01cb5983400732b"):
            git(fixture, "fetch", "--no-tags", "--depth=1", "https://github.com/vixttha/Code-Stack.git", revision)
            assert git(fixture, "rev-parse", "FETCH_HEAD").decode().strip() == revision
        assert tree(fixture) == expected
        # The upstream foundation suite expects a distribution, not an installed host.
        # Replay unchanged tests against a clean fixture of the exact installed payload.
        command = [sys.executable, "-m", "unittest", "discover", "-s", "tools", "-p", "test_*.py", "-v"]
        subprocess.run(command, cwd=fixture, check=True)
        count = int(subprocess.check_output([sys.executable, "-c", "import unittest; print(unittest.defaultTestLoader.discover('tools', pattern='test_*.py').countTestCases())"], cwd=fixture, text=True).strip())
        assert count == 51, count
        print("NATIVE REGRESSIONS: 51 passed from exact installed payload fixture", flush=True)
        project = tmp / "project"
        init(project)
        (project / "sample.py").write_text("raise RuntimeError('target must not execute')\n", encoding="utf-8")
        (project / "pyproject.toml").write_text('[project]\nname = "synthetic-fixture"\nversion = "0.1.0"\n', encoding="utf-8")
        commit(project)
        target = git(project, "rev-parse", "HEAD").decode().strip()
        out = tmp / "review"
        subprocess.run([sys.executable, str(ROOT / "tools/stack.py"), "--repo", str(project), "--ref", target, "--out", str(out)], check=True)
        receipt = json.loads((out / "receipt.json").read_text(encoding="utf-8"))
        registry = json.loads((out / "code-stack.json").read_text(encoding="utf-8"))
        assert registry["source_commit"] == target
        assert receipt["runtime_validated"] is False
        assert set(receipt["outputs_sha256"]) == {"REPORT.md", "code-stack.json"}
        for name, digest in receipt["outputs_sha256"].items():
            assert hashlib.sha256((out / name).read_bytes()).hexdigest() == digest
        assert not git(project, "status", "--porcelain")
        assert not git(ROOT, "status", "--porcelain", "--untracked-files=no")
        assert {p.name for p in (ROOT / "state").iterdir()} == {"README.md"}
        print("LIVE CLI: exact synthetic source binding, output digests, no target execution or state changes", flush=True)
    print("PUBLIC_TOOLS_CODE_STACK_PASS", flush=True)

if __name__ == "__main__":
    main()
