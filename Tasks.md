Create a EKS cluster with Terraform.

Create a Deployment (3 replicas) → scale to 6 → update image → rollback

Create PV + PVC and mount into nginx → verify persistence after pod restart

Taint a node and deploy pod using tolerations

Understand the difference b/w nodeSelector vs NodeAffinity vs Taint and Tolerations 

Debug failing pods:

    - ImagePullBackOff

    - CrashLoopBackOff

    - Pending (no resources)

    - FailedScheduling (taints)


## Common Kubernetes issues 

can vary depending on the specific setup, configurations, and applications running on the cluster. However, some issues tend to surface more frequently due to various factors. Here are some common Kubernetes issues along with potential causes and solutions:


Pod scheduling failures: Pods failing to schedule onto nodes due to resource constraints or affinity/anti-affinity rules.
Cause: Resource requests exceeding node capacity, resource quotas, or taints/tolerations not matching.
Solution: Adjust resource requests/limits, review node capacity, update affinity/anti-affinity rules, or add more nodes to the cluster

Networking problems: Issues with pod-to-pod communication or accessing services.
Cause: Misconfigured network policies, CNI plugin issues, or firewall rules.
Solution: Review network policies, check CNI plugin logs, ensure firewall rules allow necessary traffic.
ImagePullBackOff: Pods failing to pull container images.
Cause: Inaccessible image repository, incorrect image name/tag, or authentication issues.
Solution: Verify image repository accessibility, correct image name/tag, and ensure proper authentication.

Resource leaks: Pods or containers consuming excessive resources over time.
Cause: Memory leaks, CPU spikes, or misconfigured resource requests/limits.
Solution: Monitor resource usage, identify and fix memory leaks, adjust resource limits, and optimize application performance.


Storage problems: PersistentVolumeClaims (PVCs) not binding or volumes not mounting properly.
Cause: Misconfigured storage classes, lack of available storage, or driver issues.
Solution: Check storage class configuration, ensure storage provisioner is running, and review storage driver logs.


ImagePullBackOff: Pods failing to pull container images.
Cause: Inaccessible image repository, incorrect image name/tag, or authentication issues.
Solution: Verify image repository accessibility, correct image name/tag, and ensure proper authentication.


