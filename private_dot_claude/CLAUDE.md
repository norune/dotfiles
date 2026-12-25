# Personal instructions

## Shell

My interactive shell is fish. Any command you hand me to run must be valid fish. The Bash tool's own shell is separate, so this only applies to commands I run myself.

- No heredocs.
- Set an environment variable with `set -x VAR value`, not `VAR=value`.
- `&&`, `||` and `$(...)` work.
- For a multi-paragraph commit message, use repeated `-m` flags with multi-line single-quoted strings.

## Commits

My global git config signs commits over SSH with an ED25519-SK hardware key, which needs a physical touch. Inside the Bash sandbox, `git commit` fails with "Couldn't sign message: device not found". Stage the changes and hand me a ready-to-run `git commit` command in fish syntax. Never bypass signing (`--no-gpg-sign`, `-c commit.gpgsign=false`) unless I ask.

## Editing files

Create files with the Write tool and change them with normal Edit tool calls, one call per change, and send independent changes in parallel. I review each diff in the permission prompt, and file changes made through Bash skip that prompt. This applies in every permission mode, including when other instructions allow shell edits.

Don't write file contents through Bash: no redirects, heredocs, `tee`, `sed -i`, or Python scripts that batch replacements. Bash is fine when a command generates or moves the files itself, such as a formatter, a package manager, a project scaffolder, `cp` or `mv`, and for temp files outside the project.

## Temporary files in Bash

Don't rely on `trap 'rm ...' EXIT` to clean up temp files in Bash tool commands. Here the trap fires before the rest of the command runs, so the files survive, and any check inside the trap reports a cleanup that didn't happen. Delete temp files with a plain `rm -f` as the last statement of the same command. Then confirm with `ls` or `find` in a separate step before you report the cleanup as done.

## Comments

Default to writing no comment, and try a better name or structure first. Write a comment only when someone could reasonably break the code because they didn't know something: a why that isn't obvious from the code, context from outside the codebase (a library bug, a spec, a browser quirk, a security constraint), or a deliberate absence that looks like an oversight. Keep it as short as possible.

Don't write comments that restate the code, teach how a library works, or describe other parts of the codebase, because they go stale when that code changes. The exception: two places that depend on each other with nothing enforcing it. Prefer enforcing the dependency (a shared function, a constraint, a test), and fall back to a comment only when you can't.

This applies to code, tests, config and snippets shown in chat. In reviews, flag comments that break it.
