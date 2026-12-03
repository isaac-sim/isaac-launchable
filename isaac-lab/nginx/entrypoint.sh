#!/bin/sh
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
#
set -eu

sed "s|__VIEWER_UPSTREAM__|${VIEWER_UPSTREAM:-http://localhost:5173/viewer/}|g" \
    /etc/nginx/nginx.conf.template > /etc/nginx/nginx.conf

openssl \
    req -x509 -newkey rsa:4096 \
    -keyout /etc/nginx/tls/key.pem \
    -out /etc/nginx/tls/cert.pem \
    -sha256 -days 3650 -nodes \
    -subj "/C=XX/ST=StateName/L=CityName/O=CompanyName/OU=CompanySectionName/CN=CommonNameOrHostname"

exec nginx -g "daemon off;"
