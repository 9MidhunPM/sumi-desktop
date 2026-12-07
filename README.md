# Sumi Desktop

A glass desktop for **Arch Linux + Hyprland**, built with Quickshell. Quiet surfaces, expressive motion, and a keyboard-first command hub.

![Sumi desktop with the original Ember wallpaper and synthetic priorities](docs/screenshots/desktop.png)

| Command hub | Quick settings |
| --- | --- |
| ![Keyboard launcher with a synthetic Sumi Notes application](docs/screenshots/launcher.png) | ![Quick settings with unavailable hardware and a synthetic brightness fixture](docs/screenshots/quick-settings.png) |

These are earlier nested Hyprland captures using distributable wallpapers and synthetic content; the current interface may differ. Brightness is a test fixture; physical devices were isolated. See [verification](docs/verification.md) for what was exercised.

## What you get

- A glass bar, workspace overview, and anchored panels.
- A searchable launcher with local learning, files, clipboard history, and window navigation.
- Audio, network, Bluetooth, brightness, night-light, and power controls that handle missing hardware.
- Notification history, Do Not Disturb, MPRIS media controls, and a focus timer.
- Three original landscapes—Ember, Tide, Ink—with 25 color presets and matching widget layouts.
- Desktop clock, optional Spotify widget, priorities, deadline, and a widget editor.
- Screenshots, annotation, recording, lock, idle handling, and adaptive or reduced motion.
- An installer with explicit collision consent, verified backups, updates, rollback, and ownership-aware removal.

The optional Thursday adapter connects to a separately configured backend; companion code and the private Codex integration are excluded. MIT-licensed source and original wallpapers; the Arch mark retains its [separate license](assets/README.md).

## Before you install

Use an **already installed Arch Linux x86_64 system** with working networking, graphics drivers, a normal user account, and sudo access. Sumi uses Hyprland's current Lua configuration (0.55+) and Quickshell 0.3+ from official Arch repositories.

The installer does not partition disks, install GPU drivers, or replace a display manager. It shows its package operation, including a full Arch upgrade, before running it. Keep a text console available for recovery.

Install the small bootstrap tools if needed:

```sh
sudo pacman -Syu --needed git python sudo
```

## Install

```sh
git clone https://github.com/9MidhunPM/sumi-desktop.git
cd sumi-desktop
./install.sh --dry-run
./install.sh
```

Run setup as your normal user. The dry run changes no configuration, packages, services, or private state. When an existing destination is found, you must type **Back up and use Sumi** before replacement; any other answer exits unchanged. Pacman asks for confirmation separately.

Log out, choose **Hyprland** in your login screen, and sign in. From a text console, run `Hyprland`. Press **Super+Space** for the command hub, **Super+Enter** for a terminal, **Super+/** for shortcuts, and **Super+L** to lock.

The [first-run guide](docs/quickstart.md) walks through the whole process. If your shell cannot find `desktopctl`, use `"$HOME/.local/bin/desktopctl"`.

### Restoring a personal setup

This repository installs the portable Sumi desktop, including its Hyprland configuration, Quickshell bar, launcher, widgets, themes and shortcuts. It is not a byte-for-byte backup of a previous machine: personal HyprMod settings, independent Waybar, Rofi or terminal configurations, custom scripts, wallpapers, and private integrations need their own backup. Review those files before restoring them on a fresh system, especially monitor names, paths and commands. Use `~/.config/hypr/local.lua` for personal Hyprland overrides; the installer preserves unmanaged settings. See [customization and shortcuts](docs/customization.md) for the supported controls.

## Make it yours

Use Appearance to change wallpapers, palettes, and motion. Add personal compositor settings to `$XDG_CONFIG_HOME/hypr/local.lua` (normally `~/.config/hypr/local.lua`); updates retain this file and other unmanaged Hyprland files. Managed defaults may be replaced after a backup.

The installed runtime is copied into `$XDG_DATA_HOME/sumi/runtime` (normally `~/.local/share/sumi/runtime`), independent of the checkout. Notification history, launcher learning, and imported wallpapers stay in private XDG directories.

Read [customization and shortcuts](docs/customization.md) for keyboard layout, monitors, widgets, application defaults, and themes. The desktop Spotify widget is optional; Spotify is not installed by Sumi. The bar's media controls work with general MPRIS players.

## Update, recover, or remove

```sh
# From this source checkout:
git pull --ff-only
./install.sh --update

# From your installed desktop or text console:
desktopctl doctor --check
desktopctl rollback --dry-run
desktopctl uninstall --dry-run
```

Remove `--dry-run` when you want rollback or uninstall to run. Updates retain a rollback snapshot. Uninstall preserves user data, backups, and subsequently edited artifacts; changed directories are preserved as a whole. Packages and system networking services remain installed.

[Recovery and troubleshooting](docs/recovery.md) covers interrupted setup, previous-desktop recovery, and safe removal. Previous-desktop recovery is offered only when a usable backup exists.

## Verification and support

[Release verification](docs/verification.md) separates Python tests, offscreen QML tests, fresh Arch installation, and native compositor checks. Physical hardware operations and a display-manager boot are separate from isolated GUI tests; this first release does not claim a full hardware certification matrix.

See [the changelog](CHANGELOG.md), [contributing](CONTRIBUTING.md), and [security reporting](SECURITY.md). Report reproducible problems through the repository's issue forms, without attaching private state or backups.


## Workspace overview

Press **Super+Tab** to open the workspace overview. Use the arrow keys to
select a workspace, Enter to open it, and Escape to close the overview. The
grid shows windows and scales to fit the display. Pointer scrolling changes
the selection; click a workspace or window to open it.

## Dynamic island

The island keeps its opaque black surface, neutral border and compact control layout.
Search and Settings open contextual pages inside the same morphing surface; there is
no main tab strip or separate Home/Desktop landing page. Clicking the island
header opens Controls or closes the pinned island. Escape closes the whole island
from any subpage; Back provides internal navigation. Existing launcher, clipboard,
appearance and settings shortcuts enter the matching island page directly.

Controls uses the earlier compact layout: a grouped set of connectivity,
Do Not Disturb and night-light toggles sits beside music and vertical brightness
and volume controls. CPU, memory and storage usage and battery power profiles
appear below. Select Wi-Fi or Bluetooth to open its device page. Use Search in the
island header to reach other desktop tools.

Notifications, music, Wi-Fi, Bluetooth, sound devices, capture, calendar, focus,
system usage, session actions, wallpaper and widget settings are reachable inside
the island. Wi-Fi passwords and Bluetooth PIN/passkey requests stay in their
respective pages. Session actions retain explicit confirmation. Clipboard history
appears only when requested; pause, delete, clear and copy remain available there.
Search and unfinished widget edits survive internal navigation.

Notifications, brightness, volume, connectivity and battery alerts share a
prioritized preview without switching the page you are using. Notification
history marks visible entries read and supports sender-provided actions. Music
supports source selection, transport, seeking and inline sound output selection.
The contour changes with the task instead of opening a fixed-size panel. Focus,
notifications and small device lists stay compact; music, search and richer tools
receive the width and height they need. Search shrinks with its result count, and
Thursday grows for conversation or voice settings. Long content remains bounded
and scrollable. A single black silhouette grows from the compact island, without
a separate popup shelf; content is measured at its destination width before the
shape morphs. Spring motion carries the contour between destinations; content
reveals behind it, and artwork moves between compact and expanded music views.
Reduced-motion changes are immediate, while battery mode uses calmer transitions.

Use `desktopctl ipc island toggle`, `desktopctl ipc island open controls` (or
`inbox`, `media`, `thursday`, `launcher`, `appearance`), and
`desktopctl ipc island close`. Legacy `home` and `desktop` routes resolve to
Controls and Search. Appearance switches between floating island and attached notch.

Thursday is optional. Without configuration, it shows an unavailable state and
starts no companion process. See [Optional Thursday setup](shell/integrations/README.md).
The Sumi-owned adapter displays conversation history, streaming answers, voice
controls and explicit approvals without opening a second chat window. Backend
code, credentials and private conversation data are not bundled. Speech uses a
measured particle visualization; it does not claim to measure physical speakers.

Region selection, annotation and the wallpaper file picker temporarily release
island input to the native tool and restore the originating page afterward.
Cancellation, stale callbacks and failures preserve the navigation boundary.
Launching an application or selecting another window intentionally transfers focus.
