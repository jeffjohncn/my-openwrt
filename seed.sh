#!/usr/bin/env bash
set -euo pipefail
cd openwrt

# OpenClash（feed 里没有，必须自己拉）✅ 保留
git clone --depth 1 https://github.com/vernesong/OpenClash.git /tmp/openclash
mkdir -p package/luci-app-openclash
cp -r /tmp/openclash/luci-app-openclash package/

# ddns-go：25.12 官方 feed 已有 luci-app-ddns-go ❌ 删掉
# git clone --depth 1 https://github.com/sirpdboy/luci-app-ddns-go.git package/ddns-go

# Tailscale：feed 已有 tailscale + luci-app-tailscale-community ❌ 删掉
# git clone --depth 1 https://github.com/whzhni1/luci-app-tailscale.git package/luci-app-tailscale
