#!/bin/bash

set -e

curl https://raw.githubusercontent.com/kubernetes/helm/master/scripts/get --output get
chmod +x ./get
./get --version v2.9.1

curl -Lo kubectl https://storage.googleapis.com/kubernetes-release/release/$(curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt)/bin/linux/amd64/kubectl
chmod +x kubectl
mv kubectl /usr/local/bin/

rm -rf /.build