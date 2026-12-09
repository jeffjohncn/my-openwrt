#!/usr/bin/env bash
set -euo pipefail
cd openwrt

# OpenClash
git clone --depth 1 https://github.com/vernesong/OpenClash.git /tmp/openclash
mkdir -p package/luci-app-openclash
cp -r /tmp/openclash/luci-app-openclash package/

# ddns-go（含 luci-app）
git clone --depth 1 https://github.com/sirpdboy/luci-app-ddns-go.git package/ddns-go

# Tailscale（官方 feed 已有 tailscale，这里补 LuCI）
git clone --depth 1 https://github.com/whzhni1/luci-app-tailscale.git package/luci-app-tailscale
