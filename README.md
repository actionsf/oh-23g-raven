# OH-23G Raven for DCS World

![Hiller OH-23G Raven for DCS World, parked on a mountain airfield at sunrise.](art/raven-field-guide.jpg)

**[Download the 0.4.0 RC2 public prerelease](https://github.com/actionsf/oh-23g-raven/releases/tag/v0.4.0-rc2-public)**  
Free for Windows · 486.9 MB download · 823.8 MB installed

**Optional PDFs**  
[Operational manual v0.1](https://github.com/actionsf/oh-23g-raven/releases/download/v0.4.0-rc2-public/OH-23G-Raven-Operational-Manual-v0.1-Public.pdf) · [Kneeboard basics](https://github.com/actionsf/oh-23g-raven/releases/download/v0.4.0-rc2-public/Raven-RC2-Kneeboard.pdf) · [The making of a Raven](https://github.com/actionsf/oh-23g-raven/releases/download/v0.4.0-rc2-public/62-3791-Field-Post-History.pdf) · [Field postcards](https://github.com/actionsf/oh-23g-raven/releases/download/v0.4.0-rc2-public/Raven-Field-Post-Collection.pdf)

Open the PDFs separately. No extra installation is required.

The OH-23G Raven is an unarmed, single-player helicopter add-on by **ActionZach**. RC2 includes an original cockpit and exterior, synthesized sound, and seven practice missions. This repository hosts downloads, release notes, and an optional updater.


## Optional Windows updater

**[Download the double-click updater for RC2](https://github.com/actionsf/oh-23g-raven/releases/download/v0.4.0-rc2-public/Raven-Windows-Updater-Click-to-Run.zip).** Extract the whole ZIP, then double-click Raven Update.cmd. Press C to check, D to save a verified newer ZIP, or O to open GitHub releases. The launcher does not change Windows security settings or install the mod. If Windows blocks the package, use the [GitHub releases page](https://github.com/actionsf/oh-23g-raven/releases) instead.

For command-line use, extract `Update-Raven.ps1`. [View the PowerShell source](tools/Update-Raven.ps1) separately if you want to inspect it. Review the script, then open PowerShell in the folder where you saved it. To check for a newer preview than RC2:

```powershell
.\Update-Raven.ps1 -InstalledTag v0.4.0-rc2-public
```

To download the next preview to a separate `Raven Updates` folder after checking its size and SHA-256:

```powershell
.\Update-Raven.ps1 -InstalledTag v0.4.0-rc2-public -Download
```

Use your actual GitHub release tag after updating. Omit `-InstalledTag` to check or fetch the newest eligible package without comparing it to an installed version. Add `-Channel stable` to exclude prereleases. The updater checks published releases with a matching Raven ZIP, not commits, PDFs, or GitHub-generated source archives. Nothing runs in the background and nothing installs automatically. For installation or rollback, follow the release notes; keep your old ZIP and back up your existing mod folder before replacing it. If Windows marks the downloaded script as blocked, review it and use the file's Properties > Unblock if you trust it; do not change your system-wide execution policy.

## First flight

1. Under **Assets**, choose `OH-23G-Raven-0.4.0-rc2-public.zip`. Skip the automatic source archives. The release page includes installation instructions and `SHA256SUMS.txt`.
2. Once installed, find **OH-23G** in **Instant Action** on Caucasus. Try **First Lift** for a short hover or **Home Circuit** for a lap around the field.

The installed module’s **Doc** folder contains the guide and credits. For feedback, [join Discussions](https://github.com/actionsf/oh-23g-raven/discussions) or contact ActionZach at zeffer123@gmail.com.

![A raven glides over a sunlit river bend. Seen from behind, the Hiller OH-23G banks toward the same clearing.](art/valley.jpg?v=ccdb0c5)

**Two Ravens. One opportunity.**

*Both illustrations feature the RC2 model and were created outside DCS.*

Game simulation only. **THIS MATERIAL IS NOT MADE OR SUPPORTED BY EAGLE DYNAMICS SA.**
