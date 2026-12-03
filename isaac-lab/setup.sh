#!/bin/bash
# SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
compose_files=(-f docker-compose.yml -f docker-compose.override.yml)
variant="${1:-${ISAACLAB_VARIANT:-kitless}}"

case "$variant" in
    kit) ;;
    kitless)
        compose_files+=(-f docker-compose.kitless.yml)
        # Disabled profiles do not stop services from a previous Kit launch.
        docker compose "${compose_files[@]}" rm --stop --force web-viewer
        ;;
    *) echo "Usage: $0 [kit|kitless] (or set ISAACLAB_VARIANT)" >&2; exit 1 ;;
esac

docker compose "${compose_files[@]}" up -d --build --remove-orphans

if [ "$variant" = kit ]; then
    echo "Warming up Isaac Sim and Kit streaming..."
    docker exec -u root vscode sed -i \
        -e 's|^PORTABLE_ROOT="$SCRIPT_DIR/portable_root"$|PORTABLE_ROOT="$SCRIPT_DIR/kit"|' \
        -e 's|emptyStageOnStart=1|emptyStageOnStart=0|' /isaac-sim/warmup.sh
    docker exec -u root vscode install -d -o isaaclab -g isaaclab \
        /isaac-sim/kit/cache /isaac-sim/kit/data /isaac-sim/kit/logs \
        /root/.cache /root/.nv/ComputeCache
    docker exec -u isaaclab:isaaclab -w /isaac-sim vscode /isaac-sim/warmup.sh
    docker exec -u isaaclab:isaaclab -w /workspace/isaaclab vscode \
        uv run isaaclab -p scripts/tutorials/00_sim/create_empty.py \
        --livestream 2 --viz kit --kit_args=--/app/quitAfter=5000
else
    # Temporary workaround until the kitless image includes the project generator.
    docker exec -i -u isaaclab:isaaclab vscode bash -s <<'EOF'
set -euo pipefail
if [ ! -f "$ISAACLAB_PATH/tools/template/cli.py" ]; then
    release="$(cat "$ISAACLAB_PATH/VERSION")"
    archive="$(mktemp)"
    trap 'rm -f "$archive"' EXIT
    curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 \
        "https://github.com/isaac-sim/IsaacLab/archive/refs/tags/v${release}.tar.gz" -o "$archive"
    tar -xzf "$archive" -C "$ISAACLAB_PATH" --strip-components=1 "IsaacLab-${release}/tools/template"
    test -f "$ISAACLAB_PATH/tools/template/cli.py"
fi
EOF
fi
