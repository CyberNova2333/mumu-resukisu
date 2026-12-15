#!/system/bin/sh
# SPDX-License-Identifier: GPL-2.0-only
# This file is part of MuMu ReSukiSU and is licensed under GNU GPLv2-only (see LICENSE).
set -C
umask 077
[ ! -e /data/adb/resukisu-migration-test/service-ran ] && [ ! -L /data/adb/resukisu-migration-test/service-ran ] || exit 1
IFS= read -r boot_id < /proc/sys/kernel/random/boot_id || exit 1
printf '%s\n' "$boot_id" > /data/adb/resukisu-migration-test/service-ran
