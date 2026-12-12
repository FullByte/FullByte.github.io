---
date: 2023-12-22
modified: 2025-09-05
description: Context-aware kubectl commands, scoped pod cleanup, historical Dashboard notes, and AKS examples.
tags:
- Tech
- Tools
---

# Kubernetes

| What          | Where |
|---------------|-------|
| Official Page | <https://kubernetes.io/> |
| Source        | <https://github.com/kubernetes/kubernetes> |
| Download      | <https://kubernetes.io/docs/tasks/tools/> |
| Install       | Follow the platform-specific kubectl instructions above |

`kubectl` is a client for the Kubernetes API, not the cluster manager daemon. Use a client version supported by your API server (normally within one minor version). Check the context/namespace before any mutation; kubeconfig files can contain credentials or executable authentication plugins, so use only trusted files.

- Docs: <https://kubernetes.io/docs/reference/kubectl/kubectl/>
- Cheatsheet: <https://kubernetes.io/docs/reference/kubectl/cheatsheet/>
- AKS: <https://learn.microsoft.com/azure/aks/>
- AKS Concepts: <https://learn.microsoft.com/azure/aks/concepts-clusters-workloads>

## kubectl

Some basics to get information:

``` sh
kubectl config current-context
kubectl config get-contexts
kubectl get nodes
kubectl describe node your-node
kubectl get namespaces
kubectl get pods -o wide --all-namespaces
```

- Set the current context's default namespace: `kubectl config set-context --current --namespace=<your-namespace>` (changes local kubeconfig; explicit `-n` is clearer for one command).
- Dump pod logs, with label name=myLabel (stdout): ```kubectl logs -l name=myLabel -c my-container```
- Restart a deployment rollout: `kubectl rollout restart deployment/frontend`; inspect it with `kubectl rollout status deployment/frontend`. `imagePullPolicy: Always` resolves the image on startup, but cached layers may be reused; prefer immutable image references.
- Autoscale deployment `foo`: `kubectl autoscale deployment foo --cpu=20% --min=1 --max=10`. Current kubectl uses `--cpu`; older releases used `--cpu-percent=20`. Percentage-based CPU scaling requires container CPU requests and a working resource-metrics API.
- Delete an AKS node pool only after reviewing workload/storage impact: `az aks nodepool delete -n OldNodePool --cluster-name MyManagedCluster -g MyResourceGroup`. This is destructive Azure infrastructure administration, not a kubectl inspection command.

Delete only **Evicted** pods in an explicit namespace (Bash). Inspect the eviction cause and preserve needed diagnostics first; deleting these objects does not fix node pressure. This script previews names and requires confirmation, handles an empty list, and stops if inventory fails:

```bash
(
set -euo pipefail
namespace="mynamespace"
evicted="$(kubectl get pods -n "$namespace" --field-selector=status.phase=Failed \
  -o=jsonpath='{range .items[?(@.status.reason=="Evicted")]}{.metadata.name}{"\n"}{end}')"
if [[ -z "$evicted" ]]; then
    printf 'No evicted pods in %s.\n' "$namespace"
    exit 0
fi
printf 'Evicted pods in %s:\n%s\n' "$namespace" "$evicted"
read -r -p 'Delete these pods? [y/N] ' answer
if [[ "$answer" != "y" ]]; then
    printf 'Cancelled.\n'
    exit 0
fi
while IFS= read -r pod; do
    kubectl delete pod "$pod" -n "$namespace"
done <<< "$evicted"
)
```

### Port forwarding

Simple example:

``` sh
kubectl port-forward --address 127.0.0.1 pod/my-pod 8080:3000
```

The target is a **pod/resource**, not a container name. The remote application must listen on port 3000. The command stays running and ends when the selected pod terminates; keep it loopback-bound unless broader access is deliberate.

Retrieve information about resources in the cluster

- List all pods: ```kubectl get pods```
- List all deployments ```kubectl get deployments```
- List all services ```kubectl get services```
- List all nodes in the cluster ```kubectl get nodes```

Provide detailed information about a specific resource

- Get pod details ```kubectl describe pod <pod-name>```
- Get deployment details ```kubectl describe deployment <deployment-name>```
- Get service details ```kubectl describe service <service-name>```

Create a resource from a YAML or JSON file

- Create a resource from a YAML file ```kubectl create -f <filename.yaml>```
- Create a deployment using a specified image ```kubectl create deployment <deployment-name> --image=<image-name>```

Delete a resource

- Delete a pod ```kubectl delete pod <pod-name>```
- Delete a deployment ```kubectl delete deployment <deployment-name>```
- Delete a service ```kubectl delete service <service-name>```

Other

- Scale deployment replicas ```kubectl scale deployment <deployment-name> --replicas=<number>```
- Print pod logs ```kubectl logs <pod-name>```
- Execute a command on a pod ```kubectl exec -it <pod-name> -- <command>```
- Apply changes to a resource using a YAML file ```kubectl apply -f <filename.yaml>```

## Kubernetes Dashboard

**Kubernetes Dashboard is archived, deprecated and unmaintained.** The [Kubernetes documentation](https://kubernetes.io/docs/tasks/access-application-cluster/web-ui-dashboard/) recommends [Headlamp](https://headlamp.dev/) for new installations.

The old v2.4.0 raw YAML and proxy route below are retained as historical references, not current deployment instructions:

```text
https://raw.githubusercontent.com/kubernetes/dashboard/v2.4.0/aio/deploy/recommended.yaml
http://localhost:8001/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/
```

The former verification command referenced a local `recommended.yaml.txt` that was never downloaded. Later Dashboard releases used Helm and a Kong proxy; their resources/authentication are not interchangeable with that old manifest.

Do not extract a controller/default service account's secret or create a blanket `cluster-admin` binding merely to log into a UI. Kubernetes 1.24+ no longer automatically creates long-lived service-account token Secrets. For an **existing, appropriately permissioned** service account, request a short-lived token when required by the UI:

```sh
kubectl -n your-namespace create token your-service-account --duration=10m
```

The server may adjust token lifetime. Protect the token and use namespace-scoped RBAC appropriate to the task; this command does not create the account or grant it permissions. Follow the selected UI's own installation/authentication instructions.

## Azure Kubernetes Service (AKS)

Sign in and verify the intended subscription before retrieving credentials. AKS cluster names and ACR registry names are **different resources**:

```sh
az login
az account show --query "{name:name,id:id}" -o table
az aks get-credentials --resource-group myResourceGroup --name myAKSCluster
az acr login --name myRegistry
```

`get-credentials` modifies local kubeconfig; ACR login configures your local Docker client, not the cluster's image-pull identity. Configure that identity's registry permissions separately using the supported AKS/ACR procedure.

Nodepools

```sh
az aks nodepool list --cluster-name MyManagedCluster -g MyResourceGroup -o table
az aks nodepool add -g MyResourceGroup -n nodepool1 --cluster-name MyManagedCluster --node-vm-size Standard_D2s_v5 --node-count 2 --mode User
```

The add command provisions billable nodes. Choose an available, supported size/count for your region/quota and a unique pool name; the sample is not a capacity recommendation.

Pods and namespaces

```sh
kubectl get nodes
kubectl describe node your-node
kubectl get namespaces
kubectl get pods -o wide --all-namespaces
kubectl config set-context --current --namespace=your-namespace
```

### Other Kubernetes Tools

- Lens (Kubernetes IDE): <https://github.com/lensapp/lens>
- <https://learnk8s.io/troubleshooting-deployments>

## More tools

- <https://github.com/portainer/portainer>
- <https://github.com/opsgenie/kubernetes-event-exporter>
