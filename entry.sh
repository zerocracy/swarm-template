#!/usr/bin/env bash
# SPDX-FileCopyrightText: Copyright (c) 2024-2026 Zerocracy
# SPDX-License-Identifier: MIT

set -e
set -o pipefail

id=$1
if [ -z "${id}" ]; then
  echo "The first argument must be the ID of the job to process"
  exit 1
fi

home=$2
if [ -z "${home}" ]; then
  echo "The second argument must be the directory where 'base.fb' is located"
  exit 1
fi

if [ ! -d "${home}" ]; then
  echo "Directory '${home}' does not exist"
  exit 1
fi

if ! command -v judges &>/dev/null; then
  echo "'judges' executable not found. Make sure the 'judges' gem is installed."
  exit 1
fi

# Portable abspath: resolves symlinks, works on Linux and macOS
abspath() {
  local target="$1"
  while [ -L "${target}" ]; do
    target=$(readlink "${target}")
  done
  cd "$(dirname "${target}")" 2>/dev/null && pwd -P
}

self=$(abspath "$0")

judges update --summary --max-cycles=3 --no-log \
       --option "id=${id}" --option "job_id=${id}" \
       --lib "${self}/lib" "${self}/judges" "${home}/base.fb"
