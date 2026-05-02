#!/opt/homebrew/bin/bash
total_seconds=0
while getopts "m:s:" opt; do
    case $opt in
        m) echo "Minutes: $OPTARG"; total_seconds=$((total_seconds+(OPTARG * 60))) ;;
        s) echo "Seconds: $OPTARG"; total_seconds=$((total_seconds+OPTARG)) ;;
        *) echo "Invalid option: -$OPTARG" >&2 ;;
    esac
done
echo "Total seconds: $total_seconds"
while [ $total_seconds -gt 0 ]; do
    echo "Time remaining: $total_seconds seconds"
    sleep 1s
    total_seconds=$((total_seconds - 1))
done
echo "Time's up!"