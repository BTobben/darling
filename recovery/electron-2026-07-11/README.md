# Electron compatibility experiments from July 11, 2026

Each patch preserves one local rescue commit from a Darling submodule. The July test checkout and the manual QuickLookUI stash are available on the branches listed below.

| Patch | Upstream project | Base commit | Recovered commit |
|---|---|---|---|
| [IOKitUser.patch](IOKitUser.patch) | darlinghq/darling-iokituser | `534684e6748dffbd875c6cd1942477a52b66a077` | `cd9502afb1431427e65bdcd84bb1a2b7408408da` |
| [configd.patch](configd.patch) | darlinghq/darling-configd | `98e52de19c52f7938e581ed20385f38abd7fa197` | `68906b10297916c676338c4721cd29acb2a53ba4` |
| [libsystem.patch](libsystem.patch) | darlinghq/darling-Libsystem | `08df454b6eb0df9400aa4c39839a7efd6efd2c3c` | `1268a33c57308038b7b08612e6376cbf9458360c` |
| [metal.patch](metal.patch) | darlinghq/darling-metal | `ae20248dc144beab899e38752f5a530f28a0ea56` | `4f04ddd074a7fcdf4eb35957ee9165df4a692ea1` |
| [security.patch](security.patch) | darlinghq/darling-security | `3cfffcf2c5b5900169c964facdf42cc05c23005c` | `b80254f858345eb27d9903ed4f3872193f42bd7c` |

Check out the listed base in the corresponding upstream repository and apply its patch with `git am`. To recreate the original commit ID, use the author name and email from its patch as your Git committer identity and pass `--committer-date-is-author-date` to `git am`.

- `snapshot/ubuntu-electron-20260715` in BTobben/darling records the tested submodule revisions.
- `rescue/quicklookui-stash-20260705` in BTobben/darling points to the original Git stash. Its third parent holds the untracked framework files. Use `git stash show --include-untracked -p <ref>` to inspect all four changes.
- `rescue/codex-electron-compat-20260711_150544` in BTobben/darling-cocotron and BTobben/darling-foundation points to the original rescue commits.
- CoreFoundation rescue commit `76d1bb25d` is already in the history of BTobben/darling-corefoundation.
