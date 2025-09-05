#!/bin/bash

openssl genrsa -out developer.key 2048
openssl req -new -key developer.key -out developer.csr -subj "/CN=developer/O=developers"
openssl x509 -req -in developer.csr -CA /var/lib/minikube/certs/ca.crt \
    -CAkey /var/lib/minikube/certs/ca.key -CAcreateserial -out developer.crt -days 90

kubectl config set-credentials developer --client-certificate=developer.crt --client-key=developer.key

openssl genrsa -out analyst.key 2048
openssl req -new -key analyst.key -out analyst.csr -subj "/CN=analyst/O=analysts"
openssl x509 -req -in analyst.csr -CA /var/lib/minikube/certs/ca.crt \
    -CAkey /var/lib/minikube/certs/ca.key -CAcreateserial -out analyst.crt -days 90

kubectl config set-credentials analyst --client-certificate=analyst.crt --client-key=analyst.key
