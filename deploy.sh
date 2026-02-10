set -e

NAME="kubernetes-demo-api"
USERNAME="dino2584"
IMAGE="$USERNAME/$NAME:latest"

echo "Building image $IMAGE"
docker build -t $IMAGE .

echo "Pushing image $IMAGE"
docker push $IMAGE

echo "Applying Kubernetes manifests"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting Pods"
kubectl get pods

echo "Getting Services"
kubectl get services

echo "Fetching the main service"
kubectl get services $NAME-service