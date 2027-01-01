# Comparativa de almacenamiento y criterios de coste (SAA-C03)

| Servicio | Tipo | Alcance | Caso de uso habitual | Clave de coste |
| :--- | :--- | :--- | :--- | :--- |
| Amazon EBS (`gp3`) | Bloque | Una sola AZ | Discos de sistema y bases de datos en EC2 | Se paga por GB aprovisionado (independiente de uso real) |
| Amazon EFS | Sistema de archivos NFS | Multi-AZ | Contenido compartido entre varias instancias EC2 Linux | Más caro por GB que EBS; usar ciclo de vida hacia *Infrequent Access* |
| Amazon S3 | Objetos | Regional (Multi-AZ) | Backups, artefactos, logs y datos estáticos | Pago por GB usado + peticiones; bajar coste con reglas de ciclo de vida |

## Cifrado, desacoplamiento y recuperación ante desastres

- **Cifrado en reposo:** `SSE-KMS` con clave gestionada por el cliente cuando se exige auditoría de uso en CloudTrail o rotación controlada por política IAM.
- **Desacoplamiento:** `SNS` (publicación/suscripción en abanico) delante de colas `SQS` independientes con *Dead-Letter Queue (DLQ)* para aislar fallos de consumidores.
- **Estrategias DR (de menor a mayor coste y menor RTO/RPO):** *Backup and Restore* -> *Pilot Light* -> *Warm Standby* -> *Multi-Site Active-Active*.
