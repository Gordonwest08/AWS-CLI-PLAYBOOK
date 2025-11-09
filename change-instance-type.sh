#!/bin/bash

# Exit immediately if a command fails
set -e

# Usage: ./change-instance-type.sh i-0123456789abcdef0 t3.small

INSTANCE_ID=i-08c4e091ecb661209
NEW_TYPE=t3.small

if [ -z "$INSTANCE_ID" ] || [ -z "$NEW_TYPE" ]; then
  echo "Usage: $0 <instance-id> <new-instance-type>"
  exit 1
fi

echo "🟡 Stopping instance $INSTANCE_ID..."
aws ec2 stop-instances --instance-ids "$INSTANCE_ID" > /dev/null

echo "⏳ Waiting for instance to stop..."
aws ec2 wait instance-stopped --instance-ids "$INSTANCE_ID"

echo "🧩 Modifying instance type to $NEW_TYPE..."
aws ec2 modify-instance-attribute \
  --instance-id "$INSTANCE_ID" \
  --instance-type "{\"Value\": \"$NEW_TYPE\"}"

echo "🟢 Starting instance $INSTANCE_ID..."
aws ec2 start-instances --instance-ids "$INSTANCE_ID" > /dev/null

echo "✅ Instance $INSTANCE_ID successfully changed to $NEW_TYPE!"
