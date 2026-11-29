"""Turn a Claude Code session export (transcript.jsonl) into a readable Markdown file.

Usage: python3 -I tools/transcript_to_markdown.py transcript.jsonl OUT.md
Keeps the user's messages and the assistant's text replies, in order, with timestamps.
Tool calls are listed as one-line markers (tool name and its description); tool outputs and
the model's private reasoning are left out. Side-chain (subagent) messages are skipped.
"""
import json, sys


def text_of_user(content):
    if isinstance(content, str):
        return content
    parts = []
    for p in content or []:
        if isinstance(p, dict) and p.get("type") == "text":
            parts.append(p.get("text", ""))
    return "\n".join(parts)


def main(src, out):
    lines = []
    with open(src) as f:
        for raw in f:
            d = json.loads(raw)
            if d.get("isSidechain"):
                continue
            t, ts = d.get("type"), (d.get("timestamp") or "")[:16].replace("T", " ")
            m = d.get("message") or {}
            if t == "user":
                txt = text_of_user(m.get("content")).strip()
                if txt and not txt.startswith("<system-reminder>"):
                    lines.append(f"\n---\n\n### User ({ts} UTC)\n\n{txt}\n")
            elif t == "assistant":
                for p in m.get("content") or []:
                    if not isinstance(p, dict):
                        continue
                    if p.get("type") == "text" and p.get("text", "").strip():
                        lines.append(f"\n**Claude ({ts} UTC):**\n\n{p['text'].strip()}\n")
                    elif p.get("type") == "tool_use":
                        inp = p.get("input") or {}
                        desc = inp.get("description") or inp.get("action_summary") or inp.get("file_path") or ""
                        lines.append(f"- _[tool: {p.get('name', '')}]_ {str(desc)[:140]}")
    with open(out, "w") as f:
        f.write("# Claude Code session transcript (readable version)\n\n"
                "User messages and assistant replies; tool calls listed briefly; tool outputs omitted.\n")
        f.write("\n".join(lines) + "\n")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
