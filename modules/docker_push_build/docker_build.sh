#!/bin/bash

aws ecr get-login-password --region $1 --profile $2 | docker login --username AWS --password-stdin $3

docker build --platform linux/amd64 -t $4 $5

docker tag $4 $3:$4

docker push $3:$4

