#!/system/bin/sh
# Resolve CPU thermal zone dynamically (numbering differs between Android and recovery).
for z in /sys/class/thermal/thermal_zone*; do
    if [ "$(cat "$z/type" 2>/dev/null)" = "cpuss-0" ]; then
        ln -sfn "$z/temp" /dev/cpu_temp
        exit 0
    fi
done

# Fallback to known recovery cpuss-0 zone on pineapple
if [ -r /sys/class/thermal/thermal_zone18/temp ]; then
    ln -sfn /sys/class/thermal/thermal_zone18/temp /dev/cpu_temp
fi
exit 0
