#!/bin/zsh
# Open the current project's Postgres database in harlequin.
# Connection is taken from (in order): $DATABASE_URL, the project's .env
# (DATABASE_URL, or DB_*/POSTGRES_* variables), else you are prompted.
# Extra arguments are passed to harlequin (e.g. --read-only).

env_file="${ENV_FILE:-.env}"

# Read one KEY=value from the env file without executing it.
get() {
  [[ -f "$env_file" ]] || return 0
  grep -E "^(export )?$1=" "$env_file" | tail -1 | cut -d= -f2- |
    sed -E 's/[[:space:]]+#.*$//; s/^"(.*)"$/\1/; s/^'\''(.*)'\''$/\1/'
}

first() { # first non-empty value among the given keys
  local k v
  for k in "$@"; do v="$(get "$k")"; [[ -n "$v" ]] && { print -r -- "$v"; return; }; done
}

url="${DATABASE_URL:-$(first DATABASE_URL POSTGRES_URL POSTGRES_DSN DB_URL)}"

if [[ -z "$url" ]]; then
  host="$(first DB_HOST POSTGRES_HOST PGHOST)"
  port="$(first DB_PORT POSTGRES_PORT PGPORT)"
  name="$(first DB_NAME POSTGRES_DB PGDATABASE)"
  user="$(first DB_USER POSTGRES_USER PGUSER)"
  pass="$(first DB_PASSWORD POSTGRES_PASSWORD PGPASSWORD)"
  if [[ -n "$name" || -n "$host" ]]; then
    # Password goes through the environment so it is not visible in `ps`.
    [[ -n "$pass" ]] && export PGPASSWORD="$pass"
    url="host=${host:-localhost} port=${port:-5432} dbname=${name:-postgres} user=${user:-postgres}"
  fi
fi

if [[ -z "$url" ]]; then
  print "No database settings found in \$DATABASE_URL or $PWD/$env_file."
  read -r "url?Postgres URL: "
  [[ -z "$url" ]] && exit 1
fi

# SQLAlchemy-style schemes (postgresql+asyncpg://) -> plain postgresql://
url="$(print -r -- "$url" | sed -E 's#^postgres(ql)?\+[a-z0-9]+://#postgresql://#')"

# `brew upgrade harlequin` drops the Slate Dark theme link; put it back.
harlequin --help 2>/dev/null | grep -q slate-dark || ~/.config/harlequin/install.sh

exec harlequin -a postgres "$@" "$url"
