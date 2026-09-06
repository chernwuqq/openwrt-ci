rm -rf package/emortal/luci-app-athena-led
git clone --depth=1 https://github.com/NONGFAH/luci-app-athena-led package/luci-app-athena-led
chmod +x package/luci-app-athena-led/root/etc/init.d/athena_led package/luci-app-athena-led/root/usr/sbin/athena-led

# OpenAppFilter (OAF) v7.0.1 — 编为 module(=m), 不进镜像, 放 Packages 供按需安装
# 移除 feeds 自带旧版 open-app-filter(在内核6.12下有 -Werror 编译错误), 改用本仓库 fork
rm -rf feeds/packages/net/open-app-filter
rm -f package/feeds/packages/open-app-filter
rm -rf feeds/luci/applications/luci-app-oaf
rm -f package/feeds/luci/luci-app-oaf
rm -rf feeds/packages/kernel/oaf 2>/dev/null
rm -f package/feeds/packages/oaf 2>/dev/null
git clone --depth=1 https://github.com/chernwuqq/OpenAppFilter package/OpenAppFilter