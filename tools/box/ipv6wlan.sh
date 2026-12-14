#!/system/bin/sh
# 开机后把 wlan0 的 IPv6 打开（系统 netd 在开机阶段会把它关掉）
# 逻辑：每 5 秒兜一次；等到 wlan0 拿到公网 2409: 地址且连续两轮稳定就自动退出
# 若 5 分钟内始终没等到公网前缀（比如运营商 RA 慢），也退出，不无限空转

i=0
stable=0

while [ $i -lt 60 ]; do
  if [ -e /proc/sys/net/ipv6/conf/wlan0/disable_ipv6 ]; then
    echo 0 > /proc/sys/net/ipv6/conf/wlan0/disable_ipv6 2>/dev/null
    echo 1 > /proc/sys/net/ipv6/conf/wlan0/accept_ra 2>/dev/null
    echo 1 > /proc/sys/net/ipv6/conf/wlan0/autoconf 2>/dev/null
  fi

  # 只认公网前缀（2409:），ULA(fd8f:) 不算数
  if ip -6 addr show dev wlan0 2>/dev/null | grep -q "inet6 2409:"; then
    stable=$((stable + 1))
    if [ $stable -ge 2 ]; then
      exit 0
    fi
  else
    stable=0
  fi

  sleep 5
  i=$((i + 1))
done