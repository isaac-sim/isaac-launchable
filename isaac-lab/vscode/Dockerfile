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
ARG ISAACLAB_IMAGE=nvcr.io/nvidia/isaac-lab:3.0.0
FROM ${ISAACLAB_IMAGE}

USER root

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
	build-essential \
	cmake \
	curl \
	git \
	git-lfs

RUN curl --proto '=https' --proto-redir '=https' -fsSL https://code-server.dev/install.sh | sh -s -- --version=4.138.0

RUN apt-get update && \
	apt-get install -y --no-install-recommends \
	unzip \
	dnsutils \
	iproute2 \
	jq

ENV WORKSPACE_DIR=/workspace

COPY --chown=isaaclab:isaaclab ./README.md ${WORKSPACE_DIR}/README.md
COPY --chown=isaaclab:isaaclab ./settings.json ${WORKSPACE_DIR}/.vscode/settings.json

USER isaaclab:isaaclab

RUN code-server \
    --install-extension ms-python.python \
    --install-extension ms-toolsai.jupyter \
    --force ${WORKSPACE_DIR}

USER root

COPY entrypoint.sh /entrypoint.sh

# OV Cache Directories
RUN mkdir -p /root/.cache/ov
RUN mkdir -p /root/.local/share/ov

# Fix permissions for isaaclab user
RUN chown -R isaaclab:isaaclab /workspace /root/.cache/ov /root/.local/share/ov && \
    if [ -d /isaac-sim/kit/cache ]; then chown -R isaaclab:isaaclab /isaac-sim/kit/cache; fi

RUN user_home="$(getent passwd isaaclab | cut -d: -f6)" && \
    mkdir -p "${user_home}/.cache" && \
    chown -R isaaclab:isaaclab "${user_home}/.cache"

USER isaaclab:isaaclab

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD curl -fsS http://127.0.0.1:8081/healthz || exit 1

ENTRYPOINT ["/bin/bash"]

CMD ["/entrypoint.sh"]
