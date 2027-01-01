# RB-02: Fallo de resolución DNS interna (CoreDNS)

## Síntoma
Los pods resuelven direcciones IP pero fallan al conectar por nombre de servicio (`postgres.lab-app.svc.cluster.local`).

## Comprobación
    kubectl get pods -n kube-system -l k8s-app=kube-dns -o wide
    kubectl get svc kube-dns -n kube-system
    kubectl get endpoints kube-dns -n kube-system
    kubectl logs -n kube-system -l k8s-app=kube-dns --tail=30

## Causas habituales y resolución
- **Sin *endpoints* en `kube-dns`:** pods de CoreDNS caídos o CNI sin inicializar en el nodo trabajador.
- **Tráfico bloqueado entre nodos:** verificar en `nftables` que el puerto VXLAN (`UDP 8472` en Flannel) está permitido dentro de la subred de nodos.
- **Reenvío externo roto:** comprobar `/etc/resolv.conf` del nodo y el `ConfigMap` `coredns` en `kube-system`.
