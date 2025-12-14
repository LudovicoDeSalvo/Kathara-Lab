#!/bin/bash

ID="2215073"

mkdir -p /shared/keys
cd /shared/keys

# Create the CA
openssl genrsa -out ca.key 2048
openssl req -new -x509 -days 365 -key ca.key -out ca.crt -subj "/CN=$ID"

# Create server certificate (vpn_server)
openssl genrsa -out server.key 2048
openssl req -new -key server.key -out server.csr -subj "/CN=vpn_server"
openssl x509 -req -days 365 -in server.csr -CA ca.crt -CAkey ca.key -set_serial 01 -out server.crt

# Create client 1 certificate (vpn_client_1)
openssl genrsa -out client1.key 2048
openssl req -new -key client1.key -out client1.csr -subj "/CN=vpn_client_1"
openssl x509 -req -days 365 -in client1.csr -CA ca.crt -CAkey ca.key -set_serial 02 -out client1.crt

# Create client 2 certificate (vpn_client_2)
openssl genrsa -out client2.key 2048
openssl req -new -key client2.key -out client2.csr -subj "/CN=vpn_client_2"
openssl x509 -req -days 365 -in client2.csr -CA ca.crt -CAkey ca.key -set_serial 03 -out client2.crt

# Generate Diffie-Hellman parameters
openssl dhparam -out dh.pem 2048

echo "Keys generated successfully in /shared/keys/"
