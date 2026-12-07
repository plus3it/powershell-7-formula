powershell-7:
  lookup:
    {%- if grains.os_family == "RedHat" %}
    pkg:
      download_uri: 'https://github.com/PowerShell/PowerShell/releases/download/v7.6.2/powershell-7.6.2-1.rh.x86_64.rpm'
      install_root: '/apps/microsoft/powershell/7.6.2'
    {%- elif grains.os_family == "Windows" %}
    pkg:
      download_uri: 'https://github.com/PowerShell/PowerShell/releases/download/v7.6.2/PowerShell-7.6.2-win-x64.msi'
      version: '7.6.2'
    {%- endif %}
