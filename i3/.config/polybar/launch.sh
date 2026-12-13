#!/usr/bin/env bash

# Tắt toàn bộ các tiến trình Polybar đang chạy ẩn (nếu có)
killall -q polybar

# Chờ cho đến khi các tiến trình cũ bị khai tử hoàn toàn
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Khởi chạy thanh bar tên là "mybar" dựa theo config.ini
polybar mybar 2>&1 | tee -a /tmp/polybar.log & disown
