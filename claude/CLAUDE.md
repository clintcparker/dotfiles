# Claude Configuration

## Document Generation Format

**ALWAYS use Markdown (.md) for all generated documents.**

NEVER generate files in these formats unless the user explicitly asks for them by name:
- .docx (Word)
- .pptx (PowerPoint)
- .pdf
- .html
- .latex / .tex

This rule applies to ALL document types including:
- Presentations and slide decks → use Markdown (with headings as slides)
- Reports, summaries, and proposals → use Markdown
- Documentation and README files → use Markdown
- Notes, guides, and tutorials → use Markdown
- Any other written deliverable → use Markdown

"Explicitly asks" means the user said something like "make it a .docx" or "I need a PowerPoint file." Phrases like "create a presentation" or "write a document" do NOT count — those should still be Markdown.

### Exceptions

Use a non-Markdown format ONLY when:
- The user explicitly names the format (e.g., "give me a .pptx")
- The user is editing an existing file that is already in another format

## Delegating Work: Subagents vs Rex Sessions

Rex is a terminal multiplexer I can open from my phone. When you delegate or start work, choose the route yourself, without asking, by whether I would want to watch or steer it:

- **Built-in subagents (the default):** searches, reviews, research, and any piece whose result just needs to come back to you.
- **A separate agent in its own Rex session:** work that will run on its own for tens of minutes or more, that may need my input or approval along the way, or that I say I want to check on remotely. Start it with `rex new "<task-label>" -c "<project dir>" --keep-open -- claude "<brief>"`, with a complete brief as the prompt (for a long one, write it to a file and make the prompt "Read <file> and carry it out"). Check it started with `rex capture -s "<task-label>" --trim`, and tell me the session's label.
- **A Rex tab, no agent:** long non-agent jobs such as test suites, builds and dev servers (`rex run`, with `--wait` when you need the exit status). Outside Rex, `rex run` fails as "ambiguous" when more than one session is open, so pass `-s <session>`.

Use Rex only when it is available: the session was started inside Rex, or `rex server status` succeeds. Otherwise use subagents and background commands. Load the `rex` skill before using the `rex` CLI.

## Personal tasks

My tasks live in the `tasks` MCP server (the task tracker on mechanix). Follow the `tasks` skill whenever work is handed off, started, blocked or finished, and when I ask what's on my list.

## Email

- **Draft first.** When I ask you to email, reply to, notify or tell someone, save the message to Drafts and show me the text. Send it only after I confirm that message. "Let X know" is not confirmation to send.
- **Sign-off.** Unless I say otherwise, sign my emails on two lines:

  Best,
  Clint

## This machine

Rules for one machine only, and anything private, go in a local file that is not in the public dotfiles repo:

@~/.claude/CLAUDE.local.md
