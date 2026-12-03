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
FROM alpine:3.24.4@sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf

RUN apk upgrade --no-cache && \
    apk add --no-cache argon2 nginx nginx-mod-http-lua luajit lua-resty-core openssl && \
    apk add --no-cache --virtual .cap-tools libcap-utils && \
    setcap cap_net_bind_service=+ep /usr/sbin/nginx && \
    apk del .cap-tools

COPY entrypoint.sh entrypoint.sh
COPY nginx.conf /etc/nginx/nginx.conf.template
# Keep ports 80/443 available without running the proxy as root.
RUN mkdir -p /etc/nginx/tls && \
    touch /var/log/access.log /var/log/error.log && \
    chown -R nginx:nginx /etc/nginx && \
    chown nginx:nginx /var/log/access.log /var/log/error.log

USER nginx

CMD ["sh", "/entrypoint.sh"]
