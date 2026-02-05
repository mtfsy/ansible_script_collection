#!/bin/bash

# File containing the list of hosts
HOSTS_FILE="hosts_list.txt"

# Path to the known_hosts file
KNOWN_HOSTS_FILE="$HOME/.ssh/known_hosts"

# Check if the hosts file exists
if [[ ! -f "$HOSTS_FILE" ]]; then
  echo "Error: Hosts file '$HOSTS_FILE' not found!"
  exit 1
fi

# Loop through each host in the file and add its key to known_hosts
while IFS= read -r host || [[ -n "$host" ]]; do
  echo "Adding key for host: $host"
  ssh-keyscan -H "$host" >> "$KNOWN_HOSTS_FILE" 2>/dev/null

  # Check if ssh-keyscan succeeded
  if [[ $? -ne 0 ]]; then
    echo "Failed to retrieve key for $host. Skipping..."
  fi
done < "$HOSTS_FILE"

echo "Host keys added successfully to $KNOWN_HOSTS_FILE."

