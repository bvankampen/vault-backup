#!/bin/sh
 
VERSION=1.0.0
REGISTRY=harbor.lan.ping6.nl
PROJECT=library

docker build -t $REGISTRY/$PROJECT/vault-backup/vault-backup:$VERSION .
docker tag $REGISTRY/$PROJECT/vault-backup/vault-backup:$VERSION $REGISTRY/$PROJECT/vault-backup/vault-backup:latest
docker push $REGISTRY/$PROJECT/vault-backup/vault-backup:$VERSION
docker push $REGISTRY/$PROJECT/vault-backup/vault-backup:latest

