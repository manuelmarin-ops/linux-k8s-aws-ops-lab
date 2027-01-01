# RB-01: Pod en Pending o CrashLoopBackOff

## Síntoma
Un pod permanece en `Pending` sin nodo asignado o reinicia en bucle (`CrashLoopBackOff`).

## Comprobación
    kubectl get pods -n lab-app -o wide
    kubectl describe pod postgres-0 -n lab-app | tail -n 25
    kubectl logs postgres-0 -n lab-app --previous --tail=30

## Causas habituales y resolución
- **`unbound immediate PersistentVolumeClaims`:** condición transitoria al crear a la vez `PVC` y `StatefulSet` (observada durante 2 s en este laboratorio con `pg-data-postgres-0`) o falta de `PersistentVolume` compatible en capacidad, `accessModes` y `storageClassName`.
- **`Insufficient cpu/memory` o `taints`:** ajustar `requests` o revisar `kubectl describe nodes`.
- **`CrashLoopBackOff`:** revisar código de salida (`OOMKilled` = `137`, error de configuración o permisos en volumen montado).
