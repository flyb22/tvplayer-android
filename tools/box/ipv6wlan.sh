#!/system/bin/sh
# 开机后把 wlan0 的 IPv6 打开（系统 netd 会在开机时把它关掉）
# 每 5 秒兜一次，持续 10 分钟，覆盖 wlan 连上 + netd 重置的窗口
i=0
while [ $i -lt 120 ]; do
  if [ -e /proc/sys/net/ipv6/conf/wlan0/disable_ipv6 ]; then
    echo 0 > /proc/sys/net/ipv6/conf/wlan0/disable_ipv6 2>/dev/null
    echo 1 > /proc/sys/net/ipv6/conf/wlan0/accept_ra 2>/dev/null
    echo 1 > /proc/sys/net/ipv6/conf/wlan0/autoconf 2>/dev/null
  fi
  sleep 5
  i=$((i+1))
done