#!/bin/sh
set -e

# Wait for the local boot daemon; never mount through the legacy symlink.
[ -d /mnt ] && [ ! -L /mnt ] || exit 0

/usr/bin/nc -G 2 -z kong-nas 445 >/dev/null 2>&1 || exit 0   # 超时不挂载

# 原生 SMB 挂载（保留备查；避免触发内核死锁）。
# 从 Samba 凭据文件读取 username= 和 password=。
# username=$(sed -n 's/^username=//p' /etc/samba/credentials)
# 将密码中的 @ 编码为 %40，不修改原始凭据。
# password=$(sed -n 's/^password=//p' /etc/samba/credentials | sed 's/@/%40/g')
# 直接在连接地址中传入账号密码；特殊字符需 URL 编码。
# option="soft,filemode=0775,dirmode=0775"
# auth="//${username}:${password}@kong-nas"
# All shares use SMB3; kong-nas has protocol_vers_map=4 in /etc/nsmb.conf.
# Linux 需改用 `mount -t cifs`
# /sbin/mount_smbfs -s -o "$option" "$auth/GitHub"     /mnt/x
# /sbin/mount_smbfs -s -o "$option" "$auth/CMIP6"      /mnt/z
# /sbin/mount_smbfs -s -o "$option" "$auth/Researches" /mnt/y
# /sbin/mount_smbfs -s -o "$option" "$auth/CUG-hydro"  /mnt/o

# NAS 挂载完成后，再挂载微信文件目录；登录时仅执行一次。
# 微信目录的脚本仍使用原生 SMB，暂不执行。
# /bin/bash "$HOME/.config/nas/mount-apps.sh"

# 每个共享使用独立缓存；写回是异步的，退出前须确认上传完成。
logs="$HOME/Library/Logs/rclone-nas"
mkdir -p "$logs"
mounts=$(/sbin/mount)

mount_share() {
    if printf '%s\n' "$mounts" | /usr/bin/grep -F " on $2 (" >/dev/null; then
        printf '已挂载，跳过：%s\n' "$2" >&2
        return
    fi

    /bin/launchctl submit -l "nas-fskit.$1" \
        -o "$logs/$1.log" -e "$logs/$1.log" -- \
        "$HOME/.local/bin/rclone" mount "nas:$1" "$2" \
        -o backend=fskit --vfs-cache-mode writes --vfs-write-back 0s \
        --cache-dir "$HOME/Library/Caches/rclone-nas/$1" \
        --vfs-cache-min-free-space 2G --noappledouble --noapplexattr
}

mount_share GitHub     /mnt/x
mount_share CMIP6      /mnt/z
mount_share Researches /mnt/y
mount_share CUG-hydro  /mnt/o
