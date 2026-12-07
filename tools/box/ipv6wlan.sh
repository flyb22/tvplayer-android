#!/system/bin/sh
# 开机后把 wlan0 的 IPv6 打开（系统 netd 在开机阶段会把它关掉）
# 逻辑：每 5 秒兜一次，一旦 wlan0 拿到全局 IPv6 地址并连续两次稳定，就自动退出
# 最长兜 5 分钟（60 次），防止 wifi 迟迟连不上时空转

i=0
stable=0

while [ $i -lt 60 ]; do
  if [ -e /proc/sys/net/ipv6/conf/wlan0/disable_ipv6 ]; then
    echo 0 > /proc/sys/net/ipv6/conf/wlan0/disable_ipv6 2>/dev/null
    echo 1 > /proc/sys/net/ipv6/conf/wlan0/accept_ra 2>/dev/null
    echo 1 > /proc/sys/net/ipv6/conf/wlan0/autoconf 2>/dev/null
  fi

  # 连续两轮都看到全局地址才算稳（防 netd 抢回后又被清掉）
  if ip -6 addr show dev wlan0 2>/dev/null | grep "scope global" | grep -q inet6; then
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
