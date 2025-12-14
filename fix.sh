#!/bin/bash

#
# This script find all the .startup files in the lab and runs them from the WSL
#

find . -type f -name "*.startup" | while read -r filepath; do
    
    filename=$(basename "$filepath")
    
    machine_name="${filename%.startup}"

    container_id=$(docker ps -q --filter "label=app=kathara" --filter "label=name=${machine_name}")

    if [ -n "$container_id" ]; then
        echo "Found machine '$machine_name' (ID: $container_id)"
        
        # fix permissions and execute
        docker exec -u 0 "$container_id" chmod +x "/$filename"
        docker exec -u 0 "$container_id" /bin/bash -c "/$filename"
        
        echo "SUCCESS: Executed /$filename"
    else
        echo "FAIL: container for '$machine_name' not found."
    fi
done

