# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs and configures PowerShell 7 on Enterprise Linux (`RedHat` os_family) and Windows. The `powershell-7` state includes `powershell-7.package` and `powershell-7.config`, and `powershell-7.clean` reverses them. `package/install.sls` and `config/*.sls` pick the Linux or Windows files with `grains.kernel`. On Linux, an empty `pkg:download_uri` installs the `powershell` package from the Microsoft repository RPM (`config:repo_rpm_name`, `config:repo_rpm_uri`). A `.rpm` URI installs that RPM. Any other URI is extracted as a tar archive into `pkg:install_root`, which also adds fapolicyd and SELinux settings. On Windows, `package/winrepo.sls` writes a winrepo definition and `pkg:download_uri` selects an MSI or a `.zip` (`pkg:version` is required when `download_uri` is set). With no `download_uri`, it queries the GitHub latest release. `config:enforce_hardening` controls `config/win_harden.sls`, and `config:theme` controls the Windows profile script. The formula is set through the `powershell-7:lookup` pillar. CI tests Linux on AlmaLinux 8 and 9, and Windows on `windows-2019`, `windows-2022`, and `windows-2025`.

### Formula-specific files

- `powershell-7/config/lin_file.sls`, `lin_clean.sls`, `win_file.sls`, `win_harden.sls`, `win_clean.sls`, and the matching `package/lin_*.sls`, `win_*.sls`, and `package/winrepo.sls`: the per-OS states. The `init`, `install`, `file`, and `clean` states only include them.
- `powershell-7/files/default/profile.ps1`: the Linux skeleton profile, copied to `/etc/skel/.config/powershell/profile.ps1`.
- `powershell-7/files/default/powershell.config.json.jinja`: the Linux `powershell.config.json` template.
- `powershell-7/parameters/os_family/RedHat.yaml.jinja` and `Windows.yaml.jinja`: the real defaults. `RedHat.yaml.jinja` picks `repo_rpm_uri` from `osmajorrelease`.
