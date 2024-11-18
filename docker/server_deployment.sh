#!/bin/bash

if [ -z "$DEPLOYMENT_IP_ADDRESS" ]
then
  echo "DEPLOYMENT_IP_ADDRESS not defined"
  exit 0
fi

git archive --format tar --output ./project.tar master

echo 'Uploading project.......:-)...Be Patient!'
rsync -avz -e 'ssh -p 2169' -dr ./project.tar root@$DEPLOYMENT_IP_ADDRESS:/tmp/project.tar
echo 'Upload complete...:-)'

echo 'Building the image...'
ssh -e ssh -p 2169 -o StrictHostKeyChecking=no root@$DEPLOYMENT_IP_ADDRESS << 'ENDSSH'
  mkdir -p /app
  rm -rf /app/* && tar -xf /tmp/project.tar -C /app
  docker compose -f /app/production.yml up --build -d --remove-orphans
ENDSSH
echo 'Build completed successfully....:-)'