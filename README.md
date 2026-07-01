# caveman-compact

**why use many token when few do trick**

A tiny Claude & Codex skill that quickly compresses any piece of text into terse,
"caveman"-style prose — keeping all the substance (code, URLs, paths, commands,
numbers), dropping the filler. Give it pasted text or a file path.

Great for shrinking prompts, `AGENTS.md`, `CLAUDE.md`, and other instruction files
that get loaded every session.

![caveman-compact usage example](assets/usage-example.png)

## Install

**Claude Code (plugin marketplace):**

```
/plugin marketplace add asidko/caveman-compact
/plugin install caveman-compact@caveman-compact
```

**Claude + Codex (one-liner):**

```bash
curl -fsSL https://raw.githubusercontent.com/asidko/caveman-compact/main/install.sh | sh
```

```powershell
irm https://raw.githubusercontent.com/asidko/caveman-compact/main/install.ps1 | iex
```

Replace `asidko` with your GitHub username.

## Use

```
/caveman-compact <text or filepath>
```

Or just ask: "compact this". For files it backs up the original to
`<name>.original.<ext>` before overwriting.

## Credit

A simplified take on [**caveman**](https://github.com/JuliusBrussee/caveman) by
Julius Brussee — same idea, stripped down to one prompt-only skill. Go star the
original.

## License

Public domain — [The Unlicense](https://unlicense.org).
