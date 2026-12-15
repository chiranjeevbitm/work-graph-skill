"""Smoke tests: python3 -m unittest discover tests"""
import json, subprocess, sys, tempfile, unittest, zipfile
from pathlib import Path
WG = Path(__file__).resolve().parents[1] / "scripts" / "wg.py"
sys.path.insert(0, str(WG.parent))
import wg as W

def run(*a):
    return subprocess.run([sys.executable, str(WG), *a], check=True, capture_output=True, text=True).stdout

class T(unittest.TestCase):
    def setUp(self):
        self.d = Path(tempfile.mkdtemp()); self.v = self.d / "v"; run("init", str(self.v))

    def test_redaction(self):
        s = "key sk-ant-abcdefghijklmnop123 card 4111 1111 1111 1111 ok 1234 5678"
        r = W.redact(s)
        self.assertNotIn("sk-ant-abc", r); self.assertNotIn("4111 1111", r); self.assertIn("1234 5678", r)

    def test_frontmatter_roundtrip(self):
        fm = {"id": "x", "projects": ["a", "b"], "title": "A: b"}
        got, body = W.parse_fm(W.dump_fm(fm) + "\nbody")
        self.assertEqual(got, fm); self.assertEqual(body.strip(), "body")

    def test_pipeline_and_idempotent_rebuild(self):
        z = self.d / "e.zip"
        with zipfile.ZipFile(z, "w") as f:
            f.writestr("conversations.json", json.dumps([{"uuid": "u1", "name": "Fix login", "created_at": "2026-12-01T00:00:00Z",
                       "updated_at": "2026-12-01T01:00:00Z", "chat_messages": [{"sender": "human", "text": "token ghp_" + "a" * 30}]}]))
        self.assertIn("new=1", run("ingest-export", str(self.v), str(z)))
        self.assertIn("skipped=0", run("ingest-export", str(self.v), str(z)))   # still pending, re-queued not duplicated
        src = next((self.v / "_sources").rglob("*.md")).read_text()
        self.assertIn("[REDACTED:github-token]", src)
        p = run("new-session", str(self.v), "--title", "Fix login", "--date", "2026-12-01", "--source", "claude-chat",
                "--key", "u1", "--projects", "app").strip()
        Path(p).write_text(Path(p).read_text().replace("_TODO 2-5 lines._", "done").replace("- None", "- 401 → skew → leeway"))
        run("mark", str(self.v), "u1", "2026-12-01T01:00:00Z", p)
        self.assertIn("SKIP", run("seen", str(self.v), "u1@2026-12-01T01:00:00Z"))
        self.assertIn("CHANGED", run("seen", str(self.v), "u1@2026-12-02T00:00:00Z"))
        run("rebuild", str(self.v))
        snap = {q: q.read_text() for q in self.v.rglob("*.md")}
        run("rebuild", str(self.v))
        self.assertEqual(snap, {q: q.read_text() for q in self.v.rglob("*.md")})
        self.assertIn("401", (self.v / "errors" / "INDEX.md").read_text())
        self.assertTrue((self.v / "projects" / "app.md").exists())
        self.assertIn("about", (self.v / "graph" / "edges.csv").read_text())

if __name__ == "__main__":
    unittest.main()
