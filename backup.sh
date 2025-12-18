#!/bin/sh

vault operator raft snapshot save --ca-cert ./files/ca.pem backup.snap 
ssh -i ./files/id_ecdsa -o UserKnownHostsFile=./files/known_hosts $SSH_USER@$SSH_HOST "mkdir -p $SSH_REMOTE_LOCATION/"
scp -i ./files/id_ecdsa -o UserKnownHostsFile=./files/known_hosts backup.snap $SSH_USER@$SSH_HOST:$SSH_REMOTE_LOCATION/ 

# sleep infinity