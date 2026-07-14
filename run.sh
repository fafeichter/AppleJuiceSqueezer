#!/bin/bash

# 1. Open the WebGL Aquarium URL 10 times in the default browser (Safari)
echo "Opening 10 Aquarium windows..."
for i in {1..10}; do
    osascript -e 'tell application "Safari" to make new document with properties {URL:"https://webglsamples.org/aquarium/aquarium.html?numFish=30000"}'
    sleep 0.5 # Brief pause to prevent browser rate-limit hiccups
done

# 2. Endlessly write 10 x 5GB files simultaneously in /tmp, delete, and recreate them
stress_disk() {
    echo "Starting parallel disk write/delete loop in the background..."
    while true; do
        # Launch 10 write operations in parallel
        for i in {1..10}; do
            dd if=/dev/zero of="/tmp/test_file_$i.tmp" bs=1m count=5000 status=none &
        done

        # Wait for all 10 background 'dd' writes to finish before moving to deletion
        wait

        # Delete them all
        rm -f /tmp/test_file_*.tmp
    done
}
# Run the parallel disk stress function in its own background process
stress_disk &

# 3. Max out all logical CPU cores
echo "Spawning infinite loops on all $(sysctl -n hw.logicalcpu) logical CPU cores..."
for i in $(seq 1 $(sysctl -n hw.logicalcpu)); do
    while :; do :; done &
done

# Keep the main script alive to manage background jobs
wait