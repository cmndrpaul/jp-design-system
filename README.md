# JP Design System (JPDS)

**Version 1.0 · Universal UI/UX Development Standard**

JPDS is a personal design system and portable AI agent skill for web, desktop, and mobile interfaces. I created it to carry the same quality standards across projects while giving each product a visual identity that fits its users and purpose.

## Design philosophy

**Flexible appearance. Consistent quality.** Start with the user's workflow, the product's purpose, and its brand. Decide how the interface should look during design planning. Apply the same expectations for clarity, usability, and quality to each project.

## Key features

- **Adaptive colors and typography** with semantic tokens, project-specific palettes and type scales, and light and dark roles where needed. [Color guide](colors.md) · [Typography guide](typography.md)
- **Responsive layouts and reusable components** with clear hierarchy, accessible control states, and feedback for asynchronous actions. [Design standard](DESIGN_SYSTEM.md) · [Component standards](components.md)
- **Motion, performance, and accessibility** with restrained transitions, reduced-motion support, and checks for keyboard use, contrast, zoom, and responsiveness. [Motion guidance](motion.md) · [Release checklist](checklist.md)
- **Anti-AI-slop standards** for purposeful visuals, honest metrics, working controls, and content that fits the product. [Visual quality rules](anti-slop.md)

## Supported AI agents

[SKILL.md](SKILL.md) uses the open [Agent Skills specification](https://agentskills.io/specification). The table lists documented personal skill directories. Windows junction creation, verification, and removal were tested for all seven destinations in an isolated profile. Discovery and invocation inside the individual clients remain untested. Custom configurations and remote or cloud sessions can use different locations. Install where the agent actually runs.

| Agent | Directory | Official documentation |
| --- | --- | --- |
| Codex | `~/.agents/skills` | [Local skill discovery](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills) |
| GitHub Copilot | `~/.copilot/skills` | [Personal skills](https://docs.github.com/en/copilot/concepts/customizations/agent-skills) |
| Cursor | `~/.cursor/skills` | [Skill directories](https://cursor.com/docs/skills#skill-directories) |
| Claude Code | `~/.claude/skills` | [Personal skills](https://code.claude.com/docs/en/skills#choose-where-skills-load) |
| Gemini CLI | `~/.gemini/skills` | [Skill discovery](https://geminicli.com/docs/cli/skills/#skill-discovery) |
| OpenCode | `~/.config/opencode/skills` | [Global skill discovery](https://opencode.ai/docs/skills/#discovery) |
| Google Antigravity | `~/.gemini/config/skills` | [App, CLI, and IDE skill directories](https://antigravity.google/docs/skills#skills-by-surface) |

## Installation

Clone JPDS into a stable location. Keep the folder named `jp-design-system` so it matches the skill metadata.

```sh
git clone https://github.com/cmndrpaul/jp-design-system.git
cd jp-design-system
```

### Windows

1. Run [install.bat](install.bat) or enter `.\install.bat` in PowerShell. Choose one or more agents by number, or enter `A` for all.
2. Run `.\verify.bat` to check all seven destinations. The script reports installed, unmanaged, missing, or conflicting entries.
3. Open your app project in VS Code or your chosen agent. Start a fresh chat and follow the quick start below.

The installer uses built-in Windows PowerShell and creates directory junctions on supported local filesystems. Run as your normal user. Each junction points to the source clone and gets an ownership record in `%LOCALAPPDATA%\JPDS\junctions`. Existing entries are preserved.

### macOS and Linux

From the JPDS clone, choose the personal skill directory for your agent from the table. This example installs for GitHub Copilot. Change `skill_dir` for other agents.

```sh
source_dir="$(pwd -P)"
skill_dir="$HOME/.copilot/skills"
link="$skill_dir/jp-design-system"

if [ "${source_dir##*/}" != "jp-design-system" ] || [ ! -f "$source_dir/SKILL.md" ]; then
  printf '%s\n' "Run this from the jp-design-system clone."
elif [ -e "$link" ] || [ -L "$link" ]; then
  printf '%s\n' "Kept existing entry at $link"
else
  mkdir -p "$skill_dir" && ln -s "$source_dir" "$skill_dir/" &&
    test -r "$link/SKILL.md" && printf '%s\n' "Installed $link"
fi
```

### Use JPDS in a VS Code project

For personal use across projects, install for **GitHub Copilot** using the Windows installer or the macOS/Linux example. Then open your **application project folder** in VS Code, open Copilot Chat, choose Agent mode, and start a new chat.

For project-scoped Copilot discovery, use `.github/skills/jp-design-system/SKILL.md` under the application project's root. To keep one local source, link `.github/skills/jp-design-system` to the JPDS clone with a Windows junction or a macOS/Linux symlink. For a team-shared install, track the full skill folder in the project or use a Git submodule pinned to a JPDS commit. Each contributor or remote agent needs the linked resources available in its own environment. [Use Agent Skills in VS Code](https://code.visualstudio.com/docs/agent-customization/agent-skills#skill-locations)

## Quick start

In Copilot Chat, type `/`, select `/jp-design-system`, and add your request. Other agents can use their native skill picker or a plain-language request such as “Use the jp-design-system skill to review this UI.” If discovery fails, check the skill directory and active agent, then start a fresh session. You can also attach [SKILL.md](SKILL.md) and make its supporting files available to the agent. [VS Code skill invocation](https://code.visualstudio.com/docs/agent-customization/agent-skills#use-skills-as-slash-commands)

## Usage examples

- **New project** — “Use JPDS to plan a scheduling app for a small clinic. Propose a palette, typography, navigation, and responsive layout before implementation.”
- **Existing project** — “Use JPDS to add a filters panel. Inspect the current components and tokens first. Match the app's brand and keep existing workflows intact.”
- **Redesign** — “Use JPDS to redesign checkout. Preserve the payment flow and validation, and improve the hierarchy, mobile layout, and error feedback.”
- **UI review** — “Review this dashboard against JPDS. Report issues by severity with file references. Check keyboard access, loading and empty states, responsive behavior, and unnecessary visual effects. Leave the code as-is.”

## Repository structure

| File | Purpose |
| --- | --- |
| [README.md](README.md) | Adoption, installation, and maintenance guide |
| [SKILL.md](SKILL.md) | Portable agent skill instructions |
| [AGENTS.md](AGENTS.md) | Repository-level guidance for coding agents |
| [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md) | Design principles, architecture, and workflow |
| [tokens.css](tokens.css) | CSS token roles, theme hooks, and motion defaults |
| [colors.md](colors.md) | Semantic colors, contrast checks, and example palettes |
| [typography.md](typography.md) | Font selection, type roles, and example values |
| [components.md](components.md) | Control behavior, interaction states, navigation, and data |
| [motion.md](motion.md) | Transitions, motion overrides, and reduced motion |
| [anti-slop.md](anti-slop.md) | Visual quality and content rules |
| [checklist.md](checklist.md) | Implementation and release verification |
| [install.bat](install.bat) | Interactive Windows installer |
| [verify.bat](verify.bat) | Windows link and skill file verification |
| [uninstall.bat](uninstall.bat) | Interactive Windows removal of recorded junctions |
| [manage-junctions.ps1](manage-junctions.ps1) | Shared Windows junction and ownership logic |

## Use the CSS token contract

Load `tokens.css` through the project's stylesheet entry point. Set `data-jpds-theme="light"` or `data-jpds-theme="dark"` on the application root and define project appearance values in a project stylesheet. If the project offers a system theme option, resolve the platform preference to one of those values. Mount overlays within the theme scope or propagate the theme to their mount point.

The shared stylesheet applies browser color-scheme hints and adjustable motion defaults. Project CSS provides colors, type, spacing, radii, shadows, and dimensions. Validate every consumed role before shipping. See [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md#token-architecture) for the mapping and verification model.

### Migrating from the earlier reference CSS

Define project-owned values before replacing the earlier stylesheet. Existing color, typography, geometry, and motion role names carry forward. The spacing scale now uses ordinal names, `--jpds-space-step-1` through `--jpds-space-step-10`. In order, these replace the former spacing suffixes 4, 8, 12, 16, 20, 24, 32, 40, 48, and 64. These suffixes describe the old names. Choose new values for the project.

## Updating

From inside the original JPDS clone, run:

```sh
git pull --ff-only
```

Local junctions and symlinks expose changes from the clone immediately. Start a new agent session if needed. For a team-shared copy or submodule, update the version in the application's repository as well.

## Uninstallation

- **Windows** — Run `.\uninstall.bat` from the JPDS folder and choose the agents to remove. It removes only junctions whose recorded target and filesystem identity match. Run `.\verify.bat` afterward. Uninstall before moving or renaming the source folder.
- **macOS and Linux** — Inspect the installed symlink with `readlink "$HOME/.copilot/skills/jp-design-system"`. If it is the link you installed and points to your JPDS clone, remove it with `unlink "$HOME/.copilot/skills/jp-design-system"`. Use your agent's path if different. Apply the same check to any project-scoped symlink.

## Contributing

Open an issue to describe the use case or suggest a change. To propose an edit, fork the repository, create a branch, and open a pull request describing the change and how you verified it. Keep guidance framework- and agent-independent, preserve adaptive design choices, and update related references and the checklist when standards change.

## License

No license has been selected in this repository. Contact the maintainer for permission to reuse, modify, or redistribute JPDS.
