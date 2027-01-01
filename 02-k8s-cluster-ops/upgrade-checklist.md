# Lista de comprobación: actualización menor y certificados

1. Comprobar caducidad de certificados en el nodo de control:
   - `sudo kubeadm certs check-expiration`
2. Guardar copia previa de `etcd`:
   - `./backup-restore-etcd.sh backup /var/backups/etcd-pre-upgrade.db`
3. Actualizar `kubeadm` en `k8s-cp`, revisar el plan y aplicar:
   - `sudo apt-mark unhold kubeadm && sudo apt-get update && sudo apt-get install -y kubeadm=<version>`
   - `sudo apt-mark hold kubeadm`
   - `sudo kubeadm upgrade plan`
   - `sudo kubeadm upgrade apply v<version>`
4. Vaciar y actualizar `kubelet` y `kubectl` en `k8s-cp`:
   - `kubectl drain k8s-cp --ignore-daemonsets`
   - `sudo apt-mark unhold kubelet kubectl && sudo apt-get install -y kubelet=<version> kubectl=<version>`
   - `sudo apt-mark hold kubelet kubectl`
   - `sudo systemctl daemon-reload && sudo systemctl restart kubelet`
   - `kubectl uncordon k8s-cp`
5. Repetir drenado, `sudo kubeadm upgrade node`, actualización de `kubelet`/`kubectl` y `uncordon` en `k8s-w1`.
