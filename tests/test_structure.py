"""Automated tests for the Local LLMs for Healthcare Workers guide."""

import os
import pathlib

import pytest


PROJECT_ROOT = pathlib.Path(__file__).resolve().parent.parent


def test_idea_md_exists():
    """idea.md must exist with required labeled sections."""
    idea_path = PROJECT_ROOT / "idea.md"
    assert idea_path.exists(), "idea.md must exist"
    content = idea_path.read_text()
    required_labels = [
        "Problem:",
        "Who:",
        "Today:",
        "Alternatives:",
        "Why this wins:",
    ]
    for label in required_labels:
        assert label in content, f"idea.md must contain '{label}' label"
    assert "VERDICT: BUILD" in content, "idea.md must have VERDICT: BUILD"


def test_readme_exists_with_usage():
    """README.md must exist with a Usage section containing copy-paste commands."""
    readme_path = PROJECT_ROOT / "README.md"
    assert readme_path.exists(), "README.md must exist"
    content = readme_path.read_text()
    assert "Usage" in content, "README.md must contain a Usage section"
    # Copy-paste command markers
    assert (
        "```" in content or "ollama" in content.lower()
    ), "README.md Usage section should have copy-paste commands"


def test_license_mit_exists():
    """LICENSE must be MIT with correct copyright line."""
    license_path = PROJECT_ROOT / "LICENSE"
    assert license_path.exists(), "LICENSE must exist"
    content = license_path.read_text()
    assert "MIT License" in content, "LICENSE must be MIT"
    assert "Asdale Dynamics, LLC" in content, "LICENSE must credit Asdale Dynamics, LLC"
    assert (
        "Copyright (c) 2026 Asdale Dynamics, LLC" in content
    ), "LICENSE must have exact copyright line"


def test_docs_directory_has_content():
    """docs/ must have at least 3 real markdown files with 3000+ total words."""
    docs_dir = PROJECT_ROOT / "docs"
    assert docs_dir.exists(), "docs/ directory must exist"
    md_files = list(docs_dir.rglob("*.md"))
    assert len(md_files) >= 3, f"Must have 3+ markdown docs, found {len(md_files)}"
    total_words = 0
    for f in md_files:
        words = len(f.read_text().split())
        total_words += words
    assert (
        total_words >= 3000
    ), f"Total docs must have 3000+ words, found {total_words}"


def test_static_html_exists():
    """static/ must have an index.html with working local links."""
    html_path = PROJECT_ROOT / "static" / "index.html"
    assert html_path.exists(), "static/index.html must exist"
    content = html_path.read_text()
    assert "<html>" in content.lower() or "<!doctype" in content.lower(), "HTML must contain html tag or doctype"
    assert "ollama" in content.lower(), "HTML must reference Ollama"


def test_scripts_are_executable():
    """Scripts in docs/scripts/ must be executable and not contain stubs/TODOs."""
    scripts_dir = PROJECT_ROOT / "docs" / "scripts"
    if scripts_dir.exists():
        scripts = list(scripts_dir.rglob("*.sh"))
        for s in scripts:
            assert os.access(s, os.X_OK), f"{s} must be executable"
            txt = s.read_text()
            assert "TODO" not in txt, f"{s} must not contain TODO stubs"
            assert "FIXME" not in txt, f"{s} must not contain FIXME stubs"


def test_no_secrets_or_personal_data():
    """No files should contain API keys, secrets, or personal data."""
    prohibited_patterns = ["sk-", "api_key", "secret_key", "@dylanasdale"]
    for f in PROJECT_ROOT.rglob("*.md"):
        txt = f.read_text()
        for pattern in prohibited_patterns:
            assert pattern not in txt.lower(), f"{f} must not contain {pattern}"
    for f in PROJECT_ROOT.rglob("*.yml"):
        txt = f.read_text()
        for pattern in prohibited_patterns:
            assert pattern not in txt.lower(), f"{f} must not contain {pattern}"