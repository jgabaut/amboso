#!/bin/bash
[[ $# -ge 1 ]] || exit 1
cat "$1" | awk '
{
    name = $1
    time = $2
    sub(/s$/, "", time)

    total[name] += time
    count[name]++
}
END {
    for (name in total)
        printf "%-30s total: %8.3fs  calls: %4d  avg: %8.3fms\n",
            name, total[name], count[name],
            total[name] * 1000 / count[name]
}' | sort -k3,3nr
