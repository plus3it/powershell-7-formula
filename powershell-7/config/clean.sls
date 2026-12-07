# -*- coding: utf-8 -*-
# vim: ft=sls

include:
{%- if grains.kernel == "Linux" %}
  - powershell-7.config.lin_clean
{%- elif grains.kernel == "Windows" %}
  - powershell-7.config.win_clean
{%- endif %}

Avoid being a null-router (config/clean) - PowerShell 7:
  test.nop: []
