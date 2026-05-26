#!/bin/bash

set -e

AWS_REGION="us-east-2"
AWS_ACCOUNT_ID="466494951615"
ECR_REPOSITORY="lambda-final-pedro"
IMAGE_TAG="latest"

IMAGE_LOCAL_NAME="${ECR_REPOSITORY}:${IMAGE_TAG}"
IMAGE_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPOSITORY}:${IMAGE_TAG}"

echo "Verificando si existe el repositorio ECR..."

aws ecr describe-repositories \
  --repository-names "$ECR_REPOSITORY" \
  --region "$AWS_REGION" > /dev/null 2>&1 || \
aws ecr create-repository \
  --repository-name "$ECR_REPOSITORY" \
  --region "$AWS_REGION"

echo "Iniciando sesión en AWS ECR..."

aws ecr get-login-password --region "$AWS_REGION" | docker login \
  --username AWS \
  --password-stdin "${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

echo "Construyendo imagen Docker..."

docker build \
  --platform linux/amd64 \
  --provenance=false \
  -t "$IMAGE_LOCAL_NAME" .

echo "Asignando etiqueta latest para ECR..."

docker tag "$IMAGE_LOCAL_NAME" "$IMAGE_URI"

echo "Subiendo imagen a ECR..."

docker push "$IMAGE_URI"

echo "Imagen subida correctamente:"
echo "$IMAGE_URI"