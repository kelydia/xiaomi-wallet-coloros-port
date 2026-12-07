#!/system/bin/sh
# STOP lspd, overwrite db, remove wal/shm, CONT
LSPD_PID=$(pidof lspd)
echo "lspd pid=$LSPD_PID"
[ -n "$LSPD_PID" ] && kill -STOP $LSPD_PID
sleep 1
nsenter -t 1 -m -- cp /data/local/tmp/mcfg_new.db /data/adb/lspd/config/modules_config.db
rm -f /data/adb/lspd/config/modules_config.db-wal /data/adb/lspd/config/modules_config.db-shm
nsenter -t 1 -m -- chmod 600 /data/adb/lspd/config/modules_config.db
nsenter -t 1 -m -- chown root:root /data/adb/lspd/config/modules_config.db
[ -n "$LSPD_PID" ] && kill -CONT $LSPD_PID
echo "=== verify apk_path in db ==="
sqlite3 /data/adb/lspd/config/modules_config.db "select module_pkg_name,apk_path from modules" 2>/dev/null || echo "(no sqlite3 cli)"
ls -l /data/adb/lspd/config/modules_config.db
