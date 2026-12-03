#!/bin/bash
# SPDX-FileCopyrightText: Copyright (c) 2025 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
# SPDX-License-Identifier: Apache-2.0
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
set -eu
 
WORKSPACE_DIR=${WORKSPACE_DIR:-/workspace}

# Set auth mode based on PASSWORD env var
if [ -z "${PASSWORD:-}" ]; then
    AUTH_MODE="none"
else
    AUTH_MODE="password"
fi

# Leave port 8080 available for Isaac Lab's built-in Viser viewer.
code-server --bind-addr=127.0.0.1:8081 \
    --auth="${AUTH_MODE}" \
    "${WORKSPACE_DIR}"
