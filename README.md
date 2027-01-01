# linux-k8s-aws-ops-lab

Laboratorio práctico de administración Linux, operación de clústeres Kubernetes y arquitectura base en AWS, documentado con ejemplos reproducibles y guías de diagnóstico (*runbooks*).

Todos los manifiestos, scripts y plantillas usan identificadores ficticios (`ejemplo.local`, rangos RFC 1918 / RFC 5737 y marcadores de cuenta) sin credenciales ni datos reales.

## Arquitectura lógica

```text
[ Internet ]
     |
  [ ALB ]  (subredes públicas - AZ-a / AZ-b)
     |
[ Nodos / Instancias App ]  (subredes privadas - AZ-a / AZ-b)
     |                 \
[ PostgreSQL / RDS ]    [ Gateway VPC Endpoint ] ---> [ Amazon S3 ]
```

## Estructura del repositorio

| Carpeta | Área | Contenido principal |
| :--- | :--- | :--- |
| `01-linux-base-hardening/` | Linux (LPIC-2) | Endurecimiento SSH, `nftables`, DNS y sincronización horaria |
| `02-k8s-cluster-ops/` | Kubernetes (CKA) | Clúster con `kubeadm`, actualización menor y copia/restauración de `etcd` |
| `03-workload-seguridad/` | Kubernetes (CKA) | Nginx + PostgreSQL con `PVC`, `RBAC` y `NetworkPolicy` |
| `04-aws-vpc-arquitectura/` | AWS (`SAA-C03`) | VPC Multi-AZ, *Security Groups*, *NACLs*, *Gateway Endpoint* a S3, ALB y ASG |
| `05-aws-datos-costes-dr/` | AWS (`SAA-C03`) | Ciclo de vida S3, KMS, SQS/SNS y comparativa EBS / EFS / S3 |
| `06-runbooks-incidencias/` | Operaciones N2/N3 | Tres guías de diagnóstico con comandos y criterios de resolución |

## Requisitos para reproducir

- **Bloques 01 a 03 (local):** 2 máquinas virtuales Linux (Ubuntu 24.04 LTS ARM64) con acceso por clave SSH y `containerd` + `kubeadm`.
- **Bloques 04 y 05 (AWS):** Cuenta de pruebas con presupuesto y alertas de facturación activas; eliminar recursos con coste por hora (ALB, NAT Gateway, RDS) al terminar cada sesión.
