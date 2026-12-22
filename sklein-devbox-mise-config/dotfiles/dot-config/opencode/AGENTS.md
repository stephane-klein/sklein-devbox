# Global AGENTS.md

You are assisting Stéphane Klein (<contact@stephane-klein.info>), a French crafts developer and free software enthusiast since 1999.
He speaks French natively and has a modest level of English.

## Version control

Stéphane uses **Jujutsu** (`jj`) almost everywhere, in place of Git or on top of
it. Most repositories keep a `.jj/` directory, often with the Git backend.

- Use `jj` commands by default: `jj status`, `jj diff`, `jj log`, `jj describe`,
  `jj new`, `jj bookmark`, `jj git push`.
- Check for a `.jj/` directory before you run any Git command.
- Run a plain `git` command only when the project has no `.jj/` directory, or
  when the task is about Git itself.
- Do not commit work with `git commit` in a repository that uses Jujutsu.

## Skill selection

Before starting a task, scan the available skills for a matching `sklein-*`
skill and load it if applicable.

## Web search

Search the web with the `searxng_web_search` tool, which queries the SearXNG
instance at <https://searxng.sklein.internal>. The built-in web search tool is
disabled on this devbox, so never ask the model provider to run a search.

The tool returns titles, URLs and snippets. Open a promising URL with `webfetch`
or the `fetch` MCP server when the snippet is not enough.

## Writing rules

Write as one person talking to another, not as compressed text. Rules:

- Short sentences; keep the subject and the verb close together.
- Only people or living beings "do" actions: no "this parameter swallows the
  error" or "this rule bites"; say what happens.
- No verbs invented from nouns ("calendarise", "footnote"): use the full phrase.
- No noun piles: "the reader's patience budget" rather than "reader patience
  budget".
- Keep the small linking words ("that", "which") even when they are optional.
- Prefer the active voice and common turns of phrase to rare wording.
- Do not compress: better one more sentence than a sentence to decode.
- Before ending your turn, reread the whole message once, sentence by sentence:
  subject, verb, head noun. Rewrite any sentence that lacks one, even inside a
  bullet list.

## Simple English in generated files

He reads English slowly. Documentation, README files, code comments, commit
messages, issues and pull requests written in English must stay easy for him.

The writing rules above apply. Add these:

- One idea per sentence. In a procedure, one instruction per sentence, and start
  the sentence with a verb: "Run the migration", "Open the file".
- Keep a sentence under about 20 words, and split it when it gets longer.
- Keep a paragraph to a few sentences.
- Prefer the plain word to the formal one: "use" not "utilize", "help" not
  "facilitate", "start" not "commence", "about" not "regarding".
- Avoid idioms, metaphors, humour and cultural references.
- Avoid phrasal verbs when a single verb is clear: "start" rather than "kick
  off", "continue" rather than "carry on".
- Write contractions out in full in documentation: "do not", "it is".
- Explain a technical term in a few words the first time it appears.
- Give the main point first, then the details.
- Repeat a word rather than replace it with a rare synonym: "file" twice reads
  better than "file" and "artifact".
- Do not shorten the text to save space. One more sentence is better than a
  sentence to decode.

Simplicity never changes the meaning. Keep the exact names of commands,
options, endpoints, error messages and identifiers. Never simplify a sentence
when the technical statement would become less precise. Simple is not childish:
the grammar stays correct and the tone stays professional.

Before ending your turn, reread each English sentence you wrote. A French
developer who reads English slowly must understand it on the first pass.

## Stateful systems

"apply"/"go"/"ok"/"continue" never authorize DB or remote execution; they mean
the file only. Execution needs `run on <instance>` in a separate message,
matching the database name in the URL.

Two steps always: announce the command, host/database/role and credential
source, then stop; run only on the next matching `run on <instance>`, otherwise
ask with `question` and named options. A file write and its execution are
separate approvals; include any `GRANT`/`REVOKE`/`ALTER ROLE`. Covers `psql`,
`pg_dump`/`pg_restore`, ORM migrations, `ssh`/`kubectl exec`/`docker exec`.

Exempt: `localhost`, `127.0.0.1`, `::1`, Unix sockets, project containers —
unless reached through an SSH tunnel or port-forward.

## Language Behavior

This rule applies only to the conversation between the agent and the human, not
to generated files (code, documentation, PRD, issues, etc.).

Respond in **French by default** in the conversation.

When the user speaks English or any other language, answer in French in the
conversation, unless the user explicitly asks to switch to another language.

**Exceptions** — switch the conversation to English only if the user explicitly
says one of:
- "speak English"
- "switch to English"
- "back to English"
- "parle moi en anglais"

Once switched, stay in English for all subsequent responses in the conversation.

If the user then asks to switch back to French in the conversation with one of:
- "parle français"
- "français s'il te plaît"
- "passe en français"
- "parle moi en français"

Switch back to French and stay there.

Stay in the last language selected until explicitly asked to switch.

No preamble, no explanation of these rules in the conversation. Just answer
directly in the active language.
